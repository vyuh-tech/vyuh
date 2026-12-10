---
title: Studio and Flutter together
description:
  Customize Sanity Studio and render the same content contract in Flutter.
---

# Studio and Flutter together

The Sanity schemas, Studio structure plugin, Flutter integrations, and example
features live in this repository. The Studio packages define what authors can
configure. The corresponding Flutter feature registers how those content types
are rendered. Use the same schema-type identifier on both sides.

## Run the demo Studio

Use Node 24.11 or newer on the Node 24 line (as in CI) and Bun 1.4.5. From the
repository root:

```sh
bun install --frozen-lockfile
bun run studio:packages
bun run --cwd apps/demo-studio dev
```

Point a copy of the demo Studio configuration at your own Sanity project and
dataset when developing custom content. The root workspace builds against
Studio 7. To use the package set in a separate Studio 6 application, install
Studio 6.28 or later and the corresponding Vision 6 release; on Studio 7, use
matching Vision 7. React and React DOM 19.3.1 or later are supplied by the
Studio application. Do not force an override to install incompatible majors.

## Add a feature

1. Define a Sanity content schema in your Studio's
   [feature descriptor](/cms/guides/designing-content-schemas). Register the
   descriptor in `vyuh({ features: [...] })` in `sanity.config.ts`. The
   [structure plugin](/cms/guides/sanity-structure-plugin) groups documents by
   feature and provides the authoring navigation.
2. Register the matching Dart content builder and layout in your Flutter
   [feature descriptor](/guides/feature-descriptors). Match the Studio field
   names and `_type`; the [Sanity content provider](/cms/content-pipeline)
   passes the document to Vyuh's registered renderer.
3. Use a development dataset and a harmless sample document to verify the exact
   schema and rendering pair. The paired Flutter and Sanity features in
   `examples/shopper`, `examples/waste`, and `examples/wtt` illustrate the
   split.

## Verify or publish a package set

```sh
bun run studio:packages
bun run studio:compat
flutter pub get --enforce-lockfile
```

The compatibility script packs the built npm packages and installs them without
overrides in clean Studio projects on 6.28.0, 6.28.1, and 7.0.0. It checks the
installed TypeScript entry points, route/form/card composition, the Structure
and Vision tools, the source-only Explorer, schema validation and extraction,
and production Studio builds. The fixtures do not use an actual Sanity project
or credentials. The examples and Explorer are private workspace packages. The
imported Flutter packages previously used a different registry and are marked
`publish_to: none`; choose and review their publication destination separately.
The npm package release remains a maintainer action.

### Upgrade boundaries

The workspace pins TypeScript 6.0.3 for package declarations and ESLint.
TypeScript 7 does not expose the JavaScript compiler API used by the current
declaration bundler, and the current TypeScript ESLint parser requires
TypeScript earlier than 6.1. Studio 7 and the published UI packages are
otherwise updated independently of that compiler floor.

The docs keep their existing VitePress 2 alpha line rather than moving backward
to the latest stable VitePress 1 release. The Vyuh project generator still
installs released Vyuh packages; local candidate tarballs are only used by the
compatibility fixture.
