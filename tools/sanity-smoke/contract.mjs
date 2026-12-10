import assert from 'node:assert/strict';
import { test } from 'node:test';
import { visionTool } from '@sanity/vision';
import { structureTool } from 'sanity/structure';
import { bootstrap, FeatureDescriptor } from '@vyuh/sanity-schema-core';
import { vyuh } from '@vyuh/sanity-plugin-structure';
import {
  actionName,
  checklist,
  checklistIcon,
  checklistName,
  conditionName,
  features,
  layoutName,
  makeFixtureFeature,
  noteName,
} from './features.ts';

const schemas = bootstrap(features);
const named = (name) => {
  const match = schemas.filter((schema) => schema.name === name);
  assert.equal(match.length, 1, 'expected one definition for ' + name);
  return match[0];
};
const field = (schema, name) => {
  const match = schema.fields?.find((f) => f.name === name);
  assert(match, 'missing field ' + name + ' in ' + schema.name);
  return match;
};
function includesDefinition(node, typeName) {
  if (!node || typeof node !== 'object') return false;
  if (node.name === typeName || node.type === typeName) return true;
  return Object.values(node).some((value) =>
    includesDefinition(value, typeName),
  );
}

test('all five shipped schema features and host customization appear in the composed graph', () => {
  for (const name of [
    'vyuh.route',
    'vyuh.conditionalRoute',
    'vyuh.category',
    'vyuh.card',
    'vyuh.form',
    'vyuh.stepForm',
    'vyuh.formfield.dependency',
    'auth.emailPasswordForm',
    'auth.oauthSignIn',
    'vyuh.content.onboarding',
    checklistName,
    noteName,
  ])
    named(name);
  assert.equal(named(checklistName).type, 'document');
  assert.equal(field(named(noteName), 'label').type, 'string');
  assert(includesDefinition(field(named(checklistName), 'notes'), noteName));
});

test('route regions and forms retain the host’s custom item and their own items', () => {
  const regions = field(named('vyuh.route'), 'regions');
  for (const name of [
    noteName,
    'vyuh.form',
    'auth.emailPasswordForm',
    'vyuh.content.onboarding',
  ]) {
    assert(includesDefinition(regions, name), 'route lost ' + name);
  }
  const form = named('vyuh.form');
  for (const name of [
    noteName,
    'vyuh.formfield.text',
    'vyuh.formfield.dependency',
    'auth.hintActionText',
  ]) {
    assert(includesDefinition(form, name), 'form lost ' + name);
  }
});

test('host card layouts, actions and conditions compose without removing defaults', () => {
  const layout = field(named('vyuh.card'), 'layout');
  assert(includesDefinition(layout, layoutName));
  assert(includesDefinition(layout, 'vyuh.card.layout.default'));
  assert(includesDefinition(named('vyuh.action'), actionName));
  assert(includesDefinition(named('vyuh.condition'), conditionName));
});

test('Coach Marks are present in both content modifier families', () => {
  const modifiers = field(named('vyuh.card'), 'modifiers');
  assert(includesDefinition(modifiers, 'modifier.coachmark'));
  assert(includesDefinition(modifiers, 'modifier.coachmark.container'));
});

test('reusing schema builders leaves previous workspace output unchanged', () => {
  const withoutCustomFeature = bootstrap(
    features.filter((feature) => feature.name !== 'studio-smoke'),
  );
  const defaultRoute = withoutCustomFeature.find(
    (schema) => schema.name === 'vyuh.route',
  );
  assert(defaultRoute, 'second workspace lost the default route');
  assert(!includesDefinition(field(defaultRoute, 'regions'), noteName));
  assert(
    includesDefinition(field(named('vyuh.route'), 'regions'), noteName),
    'second workspace changed the first workspace schema',
  );
  for (const [schemaName, customType] of [
    ['vyuh.action', actionName],
    ['vyuh.condition', conditionName],
  ]) {
    assert(
      !includesDefinition(
        withoutCustomFeature.find((schema) => schema.name === schemaName),
        customType,
      ),
    );
    assert(
      includesDefinition(named(schemaName), customType),
      'second workspace changed the first one: ' + schemaName,
    );
  }
  assert.equal(
    field(named(checklistName), 'label').validation,
    field(checklist, 'label').validation,
  );
  assert.equal(named(checklistName).icon, checklistIcon);
});

test('structure registers the real Structure and Vision tools and route templates', () => {
  const configured = vyuh({ features });
  const plugins = new Set(configured.plugins?.map((plugin) => plugin.name));
  assert(plugins.has(structureTool().name), 'Structure plugin missing');
  assert(plugins.has(visionTool().name), 'Vision plugin missing');
  const route = configured.schema?.templates?.find(
    (template) => template.id === 'route-by-category',
  );
  assert.equal(route?.schemaType, 'vyuh.route');
  assert.deepEqual(route?.value?.({ categoryId: 'fixture-category' }), {
    category: { _type: 'reference', _ref: 'fixture-category' },
  });
  const conditional = configured.schema?.templates?.find(
    (template) => template.id === 'conditional-route-by-category',
  );
  assert.equal(conditional?.schemaType, 'vyuh.conditionalRoute');
});

test('invalid host composition fails loudly instead of silently dropping schema', () => {
  assert.throws(() => bootstrap([]), /No features found/);
  assert.throws(
    () => bootstrap([makeFixtureFeature()]),
    /No "system" feature found/,
  );
  const fixtures = makeFixtureFeature();
  const collision = new FeatureDescriptor({
    name: 'duplicate-smoke',
    title: 'Duplicate smoke',
    contentSchemaBuilders: [fixtures.contentSchemaBuilders[0]],
  });
  assert.throws(
    () => bootstrap([...features, collision]),
    /Duplicate SchemaBuilders/,
  );
});
