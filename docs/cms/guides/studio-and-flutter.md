---
title: Studio and Flutter together
description: Customize Sanity Studio and render the same content contract in Flutter.
---

# Studio and Flutter together

The Sanity schemas, Studio structure plugin, Flutter integrations, and example
features live in this repository. The Studio packages define what authors can
configure. The corresponding Flutter feature registers how those content types
are rendered. Use the same schema-type identifier on both sides.

## Run the demo Studio

Use Node 22.21 or newer (CI uses Node 24) and Bun 1.4.5. From the repository root:

```sh
bun install --frozen-lockfile
bun run studio:packages
bun run --cwd apps/demo-studio dev
```

Point a copy of the demo Studio configuration at your own Sanity project and
dataset when developing custom content. The root workspace builds against Studio
7. To use the package set in a separate Studio 6 application, install Studio
6.28 or later and the corresponding Vision 6 release; on Studio 7, use matching
Vision 7. React and React DOM 19.3.1 or later are supplied by the Studio
application. Do not force an override to install incompatible majors.

## Add a feature

1. Define a Sanity content schema in your Studio's
   [feature descriptor](/cms/guides/designing-content-schemas). Register the
   descriptor in `vyuh({ features: [...] })` in `sanity.config.ts`. The
   [structure plugin](/cms/guides/sanity-structure-plugin) groups documents by
   feature and provides the authoring navigation.
2. Register the matching Dart content builder and layout in your Flutter
   [feature descriptor](/guides/feature-descriptors). Match the Studio field
   names and `_type`; the
   [Sanity content provider](/cms/content-pipeline) passes the document to
   Vyuh's registered renderer.
3. Use a development dataset and a harmless sample document to verify the exact
   schema and rendering pair. The paired Flutter and Sanity features in
   `examples/shopper`, `examples/waste`, `examples/wtt`, and
   `examples/dental_studio` illustrate the split.

## Verify or publish a package set

```sh
bun run studio:packages
bun run studio:compat
flutter pub get --enforce-lockfile
```

The compatibility script packs the built npm packages, installs them without
overrides in clean Studio 6 and 7 projects, registers the structure plugin and
validates/builds both Studios. The examples and Explorer are private workspace
packages. The imported Flutter packages previously used a different registry
and are marked `publish_to: none`; choose and review their publication
destination separately. The npm package release remains a maintainer action.
