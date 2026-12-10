// Build the publishable package graph in dependency order so declaration
// generation sees the public entry points, not a stale registry package.
import { execFileSync } from 'node:child_process';
import { readdirSync, readFileSync } from 'node:fs';
import { resolve } from 'node:path';
import { fileURLToPath } from 'node:url';

const schemaRoot = fileURLToPath(new URL('../schemas/', import.meta.url));

export const packages = new Map(
  readdirSync(schemaRoot, { withFileTypes: true })
    .filter((entry) => entry.isDirectory())
    .flatMap(({ name }) => {
      const cwd = resolve(schemaRoot, name);
      const manifest = JSON.parse(readFileSync(resolve(cwd, 'package.json')));
      return manifest.private ? [] : [[manifest.name, { cwd, manifest }]];
    }),
);

const complete = new Set();
const active = new Set();

function build(name) {
  if (complete.has(name)) return;
  if (active.has(name)) throw new Error('Circular Studio package build: ' + name);
  active.add(name);
  const { cwd, manifest } = packages.get(name);
  for (const dependency of Object.keys(manifest.dependencies ?? {})) {
    if (packages.has(dependency)) build(dependency);
  }
  execFileSync('bun', ['run', 'build'], { cwd, stdio: 'inherit' });
  active.delete(name);
  complete.add(name);
}

if (process.argv[1] && resolve(process.argv[1]) === fileURLToPath(import.meta.url)) {
  for (const name of packages.keys()) build(name);
}
