import { memo } from 'react';
import { defineField, defineType } from 'sanity';
import {
  BuiltContentSchemaBuilder,
  FeatureDescriptor,
} from '@vyuh/sanity-schema-core';
import {
  CardDescriptor,
  RouteDescriptor,
  system,
} from '@vyuh/sanity-schema-system';
import { FormDescriptor, forms } from '@vyuh/sanity-schema-forms';
import { auth } from '@vyuh/sanity-schema-auth';
import { onboarding } from '@vyuh/sanity-schema-onboarding';
import { coachmarks } from '@vyuh/sanity-schema-coachmarks';

export const noteName = 'smoke.note';
export const checklistName = 'smoke.checklist';
export const layoutName = 'smoke.card.layout.compact';
export const actionName = 'smoke.action.preview';
export const conditionName = 'smoke.condition.toggle';

const note = defineType({
  name: noteName,
  title: 'Smoke note',
  type: 'object',
  fields: [defineField({ name: 'label', title: 'Label', type: 'string' })],
});

export const checklistIcon = memo(function ChecklistIcon() {
  return null;
});

export const checklist = defineType({
  name: checklistName,
  title: 'Smoke checklist',
  icon: checklistIcon,
  type: 'document',
  fields: [
    defineField({
      name: 'label',
      title: 'Label',
      type: 'string',
      validation: (rule) => rule.required(),
    }),
    defineField({
      name: 'notes',
      title: 'Notes',
      type: 'array',
      of: [{ type: noteName }],
    }),
  ],
});

const layout = defineType({
  name: layoutName,
  title: 'Compact smoke card',
  type: 'object',
  fields: [
    defineField({
      name: 'columns',
      title: 'Columns',
      type: 'number',
      initialValue: 2,
    }),
  ],
});

const action = defineType({
  name: actionName,
  title: 'Preview smoke checklist',
  type: 'object',
  fields: [defineField({ name: 'enabled', title: 'Enabled', type: 'boolean' })],
});

const condition = defineType({
  name: conditionName,
  title: 'Use compact smoke layout',
  type: 'object',
  fields: [defineField({ name: 'enabled', title: 'Enabled', type: 'boolean' })],
});

export function makeFixtureFeature() {
  return new FeatureDescriptor({
    name: 'studio-smoke',
    title: 'Studio smoke',
    contents: [
      new RouteDescriptor({ regionItems: [{ type: noteName }] }),
      new CardDescriptor({ layouts: [layout] }),
      new FormDescriptor({ items: [{ type: noteName }] }),
    ],
    contentSchemaBuilders: [
      new BuiltContentSchemaBuilder(note),
      new BuiltContentSchemaBuilder(checklist),
    ],
    actions: [action],
    conditions: [condition],
  });
}

export const features = [
  system,
  forms,
  auth,
  onboarding,
  coachmarks,
  makeFixtureFeature(),
];
