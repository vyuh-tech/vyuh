"""Smoke-test the local Flutter web fixture with Python Playwright.

Build tool/upgrade_smoke.dart for web first, then run this script with
CHROMIUM_EXECUTABLE pointing to a Chromium or Chrome Headless Shell binary.
The test server binds only to loopback and other browser requests are blocked.
"""

import functools
import os
import re
import sys
import threading
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
from urllib.parse import urlparse
from playwright.sync_api import sync_playwright, expect

build = Path(__file__).resolve().parents[1] / "build/web"
assert (build / "main.dart.js").is_file(), "Build the smoke target first."
handler = functools.partial(SimpleHTTPRequestHandler, directory=str(build))
server = ThreadingHTTPServer(("127.0.0.1", 0), handler)
threading.Thread(target=server.serve_forever, daemon=True).start()
origin = f"http://127.0.0.1:{server.server_port}"
problems, blocked, local_http_failures = [], [], []

with sync_playwright() as pw:
    browser = pw.chromium.launch(executable_path=os.environ["CHROMIUM_EXECUTABLE"],
                                args=["--no-sandbox", "--disable-background-networking",
                                      "--disable-component-update", "--disable-sync"])
    context = browser.new_context(service_workers="block", viewport={"width": 1100, "height": 850})

    def filter_request(route):
        url = urlparse(route.request.url)
        if url.scheme in ("data", "blob") or f"{url.scheme}://{url.netloc}" == origin:
            route.continue_()
        else:
            # Report destination host only. Never echo query strings.
            blocked.append(url.hostname or url.scheme)
            route.abort()

    context.route("**/*", filter_request)
    page = context.new_page()
    page.on("pageerror", lambda error: problems.append(str(error)))
    page.on("response", lambda response: local_http_failures.append((response.status, urlparse(response.url).path))
            if response.url.startswith(origin + "/") and response.status >= 400 else None)
    try:
        page.goto(origin, wait_until="domcontentloaded")
        dashboard = page.get_by_text("Content-driven UI", exact=True).or_(
            page.get_by_label("Content-driven UI", exact=True)).first
        expect(dashboard).to_be_visible(timeout=30_000)
        print("PASS dashboard rendered", flush=True)
        hello = page.get_by_role("button", name=re.compile("^Hello World"))
        hello.click(timeout=15_000)
        title = page.get_by_text("Synthetic upgrade smoke document", exact=True).or_(
            page.get_by_label("Synthetic upgrade smoke document", exact=True)).first
        expect(page.get_by_role("heading", name="Hello World", exact=True)).to_be_visible(timeout=20_000)
        expect(title).to_be_visible(timeout=20_000)
        desc = page.get_by_text("Loaded through the real content widget.", exact=True).or_(
            page.get_by_label("Loaded through the real content widget.", exact=True)).first
        expect(desc).to_be_visible()
        print("PASS Hello World navigation and fixture content rendered", flush=True)
        page.get_by_role("button", name="Back", exact=True).click(timeout=10_000)
        expect(dashboard).to_be_visible()
        expect(title).to_have_count(0)
        print("PASS back returned to dashboard", flush=True)
        assert not problems, problems
        assert not local_http_failures, local_http_failures
        assert not blocked, sorted(set(blocked))
        print("PASS no external requests, browser exceptions, or local HTTP errors", flush=True)
    except Exception:
        print("Browser diagnostics:", {"url": page.url, "blocked_hosts": sorted(set(blocked)),
                                       "http_errors": local_http_failures, "page_error_count": len(problems)}, file=sys.stderr)
        print(page.locator("body").aria_snapshot(timeout=3000), file=sys.stderr)
        raise
    finally:
        browser.close()
        server.shutdown()
