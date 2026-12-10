// Install the actual npm tarballs in a fresh Studio, not workspace symlinks.
// No overrides, Sanity credentials, publish, or deploy is used.
import assert from 'node:assert/strict';
import { execFileSync } from 'node:child_process';
import { mkdtempSync, readFileSync, rmSync, writeFileSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { join } from 'node:path';
import { packages } from './build_sanity_packages.mjs';

const versions = process.argv.slice(2);
if (versions.length === 0) versions.push('6.28.0', '7.0.0');
const dir = mkdtempSync(join(tmpdir(), 'vyuh-studio-compat-'));
const run = (command, args, cwd, capture = false) => execFileSync(command, args, {
  cwd,
  encoding: 'utf8',
  env: {
    ...process.env,
    CI: 'true',
    NO_COLOR: '1',
    SANITY_STUDIO_TELEMETRY_DISABLED: '1',
  },
  stdio: capture ? ['ignore', 'pipe', 'inherit'] : 'inherit',
});

try {
  const tarballs = [];
  for (const { cwd } of packages.values()) {
    const [pack] = JSON.parse(run('npm', [
      'pack', '--json', '--ignore-scripts', '--pack-destination', dir,
    ], cwd, true));
    const files = new Set(pack.files.map((file) => file.path));
    const requiredFiles = ['dist/index.js', 'dist/index.d.ts'];
    if (!/@vyuh\/sanity-schema-(auth|onboarding)$/.test(pack.name)) requiredFiles.push('LICENSE');
    for (const required of requiredFiles) {
      assert(files.has(required), pack.name + ' is missing ' + required);
    }
    assert(![...files].some((path) => path.startsWith('src/')));
    tarballs.push(join(dir, pack.filename));
  }

  for (const version of versions) {
    const cwd = mkdtempSync(join(dir, 'studio-' + version + '-'));
    const manifest = { name: 'vyuh-studio-compat', private: true, type: 'module' };
    writeFileSync(join(cwd, 'package.json'), JSON.stringify(manifest, null, 2));
    writeFileSync(join(cwd, 'sanity.config.ts'), `
import { defineConfig, defineField, defineType } from 'sanity'
import { BuiltContentSchemaBuilder, FeatureDescriptor } from '@vyuh/sanity-schema-core'
import { system } from '@vyuh/sanity-schema-system'
import { forms } from '@vyuh/sanity-schema-forms'
import { auth } from '@vyuh/sanity-schema-auth'
import { onboarding } from '@vyuh/sanity-schema-onboarding'
import { coachmarks } from '@vyuh/sanity-schema-coachmarks'
import { vyuh } from '@vyuh/sanity-plugin-structure'
const demo = new FeatureDescriptor({
  name: 'compatibility', title: 'Compatibility example',
  contentSchemaBuilders: [new BuiltContentSchemaBuilder(defineType({
    name: 'compatibilityExample', type: 'document', fields: [
      defineField({ name: 'label', title: 'Label', type: 'string' }),
    ],
  }))],
})
export default defineConfig({
  name: 'default', title: 'Vyuh Studio compatibility',
  projectId: 'vyuhdemo', dataset: 'compatibility',
  plugins: [vyuh({ features: [system, forms, auth, onboarding, coachmarks, demo] })],
})
`);
    writeFileSync(join(cwd, 'sanity.cli.ts'), `
import { defineCliConfig } from 'sanity/cli'
export default defineCliConfig({
  api: { projectId: 'vyuhdemo', dataset: 'compatibility' },
})
`);
    run('npm', ['install', '--no-audit', '--no-fund',
      ...tarballs, 'sanity@' + version, '@sanity/vision@' + version,
      'react@^19.3.1', 'react-dom@^19.3.1', 'styled-components@^6.7.0',
    ], cwd);
    const lock = JSON.parse(readFileSync(join(cwd, 'package-lock.json'), 'utf8'));
    const studios = Object.entries(lock.packages)
      .filter(([path]) => /(?:^|\/)node_modules\/sanity$/.test(path));
    assert.deepEqual(studios.map(([path, meta]) => [path, meta.version]), [
      ['node_modules/sanity', version],
    ], 'expected one host-owned Sanity installation');
    for (const name of packages.keys()) {
      assert.match(lock.packages['node_modules/' + name].resolved, /^file:/,
        'expected packed candidate for ' + name);
    }
    const studio = join(cwd, 'node_modules', '.bin', 'sanity');
    run(studio, ['schema', 'validate'], cwd);
    run(studio, ['build'], cwd);
    console.log('Verified packed Vyuh packages on Sanity Studio ' + version);
  }
} finally {
  rmSync(dir, { recursive: true, force: true });
}
