// Pack the actual public npm packages and exercise them in an isolated Studio.
// No registry overrides, Sanity credentials, data reads/writes, publish, or deploy.
import assert from 'node:assert/strict';
import { execFileSync } from 'node:child_process';
import {
  copyFileSync,
  existsSync,
  mkdtempSync,
  readFileSync,
  rmSync,
  writeFileSync,
} from 'node:fs';
import { tmpdir } from 'node:os';
import { join } from 'node:path';
import { fileURLToPath } from 'node:url';
import { packages } from './build_sanity_packages.mjs';

const versions = process.argv.slice(2);
if (versions.length === 0) versions.push('6.28.0', '6.28.1', '7.0.0');
assert(
  versions.every((version) => /^[67]\.\d+\.\d+$/.test(version)),
  'Specify stable Studio 6 or 7 versions',
);

const source = new URL('./sanity-smoke/', import.meta.url);
const root = fileURLToPath(new URL('../', import.meta.url));
const explorer = join(root, 'schemas', 'vyuh-sanity-tool-explorer');
const explorerManifest = JSON.parse(
  readFileSync(join(explorer, 'package.json')),
);
assert.equal(
  explorerManifest.private,
  true,
  'the Explorer must not become a published tarball',
);
const workspace = JSON.parse(readFileSync(join(root, 'package.json')));
const demoManifest = JSON.parse(
  readFileSync(join(root, 'apps', 'demo-studio', 'package.json')),
);
const tsc = join(root, 'node_modules', '.bin', 'tsc');
const dir = mkdtempSync(join(tmpdir(), 'vyuh-studio-compat-'));

const run = (command, args, cwd, capture = false) =>
  execFileSync(command, args, {
    cwd,
    encoding: 'utf8',
    env: {
      ...Object.fromEntries(
        Object.entries(process.env).filter(
          ([key]) => !key.startsWith('SANITY_'),
        ),
      ),
      HOME: dir,
      CI: 'true',
      NO_COLOR: '1',
      SANITY_STUDIO_TELEMETRY_DISABLED: '1',
    },
    stdio: capture ? ['ignore', 'pipe', 'inherit'] : 'inherit',
  });

function assertSingleInstall(lock, name, exactVersion) {
  const key = 'node_modules/' + name;
  const installs = Object.entries(lock.packages)
    .filter(([path]) => path === key || path.endsWith('/' + key))
    .map(([path, metadata]) => [path, metadata.version]);
  assert.deepEqual(
    installs,
    [[key, exactVersion ?? lock.packages[key]?.version]],
    'expected one host-owned installation of ' + name,
  );
}

try {
  const compilerVersion = workspace.devDependencies.typescript;
  assert.match(
    compilerVersion,
    /^\d+\.\d+\.\d+$/,
    'pin the tested declaration compiler',
  );
  assert.equal(
    run(tsc, ['--version'], root, true).trim(),
    'Version ' + compilerVersion,
  );

  const tarballs = [];
  for (const { cwd, manifest } of packages.values()) {
    const [pack] = JSON.parse(
      run(
        'npm',
        ['pack', '--json', '--ignore-scripts', '--pack-destination', dir],
        cwd,
        true,
      ),
    );
    const files = new Set(pack.files.map((file) => file.path));
    const requiredFiles = ['dist/index.js', 'dist/index.d.ts'];
    if (!/@vyuh\/sanity-schema-(auth|onboarding)$/.test(pack.name))
      requiredFiles.push('LICENSE');
    for (const required of requiredFiles) {
      assert(files.has(required), pack.name + ' is missing ' + required);
    }
    assert(
      ![...files].some((path) => path.startsWith('src/')),
      'package exposes unbuilt sources',
    );
    for (const peer of ['sanity', 'react', 'react-dom']) {
      assert(
        manifest.peerDependencies?.[peer],
        pack.name + ' needs host-owned ' + peer,
      );
      assert(
        !manifest.dependencies?.[peer],
        pack.name + ' installs its own ' + peer,
      );
    }
    assert(
      !Object.values(manifest.dependencies ?? {}).some((value) =>
        /^workspace:|^file:|^link:/.test(value),
      ),
      pack.name + ' contains a dependency only available in this checkout',
    );
    tarballs.push(join(dir, pack.filename));
  }

  for (const version of versions) {
    const cwd = mkdtempSync(join(dir, 'studio-' + version + '-'));
    writeFileSync(
      join(cwd, 'package.json'),
      JSON.stringify(
        {
          name: 'vyuh-studio-compat',
          private: true,
          type: 'module',
        },
        null,
        2,
      ),
    );
    writeFileSync(
      join(cwd, 'tsconfig.json'),
      JSON.stringify(
        {
          compilerOptions: {
            target: 'ES2022',
            module: 'ESNext',
            moduleResolution: 'Bundler',
            strict: true,
            noEmit: true,
            skipLibCheck: true,
            jsx: 'react-jsx',
            allowImportingTsExtensions: true,
          },
          include: ['*.ts', '*.tsx'],
        },
        null,
        2,
      ),
    );
    for (const name of [
      'features.ts',
      'sanity.config.ts',
      'sanity.cli.ts',
      'contract.mjs',
    ]) {
      copyFileSync(new URL(name, source), join(cwd, name));
    }
    // Explorer is a source-only plugin. Include it in the synthetic consumer
    // without making it publishable or importing a production Studio config.
    copyFileSync(join(explorer, 'src', 'index.tsx'), join(cwd, 'explorer.tsx'));

    run(
      'npm',
      [
        'install',
        '--prefer-offline',
        '--no-audit',
        '--no-fund',
        ...tarballs,
        'sanity@' + version,
        '@sanity/vision@' + version,
        ...['react', 'react-dom', 'styled-components'].map(
          (name) => name + '@' + demoManifest.dependencies[name],
        ),
        ...Object.entries(explorerManifest.dependencies).map(
          ([name, range]) => name + '@' + range,
        ),
        '@types/react@' + demoManifest.devDependencies['@types/react'],
      ],
      cwd,
    );
    const lock = JSON.parse(
      readFileSync(join(cwd, 'package-lock.json'), 'utf8'),
    );
    assertSingleInstall(lock, 'sanity', version);
    assertSingleInstall(lock, '@sanity/vision', version);
    assertSingleInstall(lock, 'react');
    assertSingleInstall(lock, 'react-dom');
    assertSingleInstall(lock, '@sanity/ui');
    assertSingleInstall(lock, '@sanity/icons');
    for (const name of packages.keys()) {
      assert.match(
        lock.packages['node_modules/' + name].resolved,
        /^file:/,
        'expected packed candidate for ' + name,
      );
    }

    const studio = join(cwd, 'node_modules', '.bin', 'sanity');
    run(tsc, ['--project', 'tsconfig.json'], cwd);
    run(process.execPath, ['--test', 'contract.mjs'], cwd);
    run(studio, ['schema', 'validate'], cwd);
    run(studio, ['schema', 'extract', '--path', 'schema-smoke.json'], cwd);

    const exported = JSON.parse(
      readFileSync(join(cwd, 'schema-smoke.json'), 'utf8'),
    );
    const exportedNames = new Set(
      exported.map((definition) => definition.name),
    );
    for (const name of [
      'smoke.checklist',
      'smoke.note',
      'vyuh.route',
      'vyuh.form',
      'vyuh.content.onboarding',
    ]) {
      assert(exportedNames.has(name), 'Studio schema extraction lost ' + name);
    }

    run(studio, ['build'], cwd);
    assert(
      existsSync(join(cwd, 'dist', 'index.html')),
      'Studio build did not emit index.html',
    );
    console.log('Verified packed Vyuh packages on Sanity Studio ' + version);
    // Discard this dependency tree before the next clean fixture.
    rmSync(cwd, { recursive: true, force: true });
  }
} finally {
  rmSync(dir, { recursive: true, force: true });
}
