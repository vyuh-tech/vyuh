---
'@vyuh/sanity-schema-auth': major
---

Support Sanity Studio v6 and v7. `sanity` is now a peer dependency
(`^6.27.0 || ^7.0.0`) instead of a dependency, so the schemas use the Studio's
own copy. The `react` and `react-dom` peers now require React 19.2.2 or later,
and the package requires Node.js 22.12 or later.
