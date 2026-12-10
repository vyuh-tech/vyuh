---
"@vyuh/sanity-plugin-structure": patch
"@vyuh/sanity-schema-auth": patch
"@vyuh/sanity-schema-coachmarks": patch
"@vyuh/sanity-schema-core": patch
"@vyuh/sanity-schema-forms": patch
"@vyuh/sanity-schema-onboarding": patch
"@vyuh/sanity-schema-system": patch
---

Refresh the Studio package dependencies, use the current Sanity UI and icon
APIs, and make the packaged schema entry points work in Node ESM as well as in
the Studio bundler. Verify clean Studio 6 and 7 installs with schema composition
and extraction checks. Keep separately composed Studio workspaces independent
when they reuse the same exported feature descriptors.
