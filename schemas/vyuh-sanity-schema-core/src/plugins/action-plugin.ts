import { defineField, defineType, SchemaTypeDefinition } from 'sanity';
import { BsLightningCharge as Icon } from 'react-icons/bs';
import { FeatureDescriptor, PluginSchemaBuilder } from '../feature-descriptor';
import { flatMap } from 'lodash-es';
import { buildGroupsFromFeatureDescriptors } from './util';
import { copySchema } from './copy-schema';

function addField(config: SchemaTypeDefinition) {
  // @ts-ignore
  const hasField = config.fields.find((f: any) => f.name === 'isAwaited');

  if (hasField !== undefined) {
    throw new Error(
      '"isAwaited" field already exists. This will be included automatically and should not be added manually.',
    );
  }

  const isAwaitedField = defineField({
    name: 'isAwaited',
    type: 'boolean',
    title: 'Wait to Complete',
    description:
      'Wait for this action to complete before proceeding with the next',
    initialValue: false,
    options: {
      layout: 'switch',
    },
  });

  // @ts-ignore
  config.fields.push(isAwaitedField);

  return config;
}

export class ActionPluginSchemaBuilder extends PluginSchemaBuilder {
  constructor() {
    super('action');
  }

  private schema = defineType({
    name: 'vyuh.action',
    type: 'object',
    title: 'Action',
    icon: Icon,
    fields: [
      defineField({
        name: 'title',
        title: 'Title',
        type: 'string',
      }),
      defineField({
        name: 'configurations',
        type: 'array',
        title: 'Configurations',
        of: [],
        options: {
          insertMenu: {
            groups: [],
          },
        },
      }),
    ],
  });

  build(descriptors: FeatureDescriptor[]): SchemaTypeDefinition[] {
    const schema = copySchema(this.schema) as any;

    const field = schema.fields.find((f: any) => f.name === 'configurations');

    const actionConfigs = flatMap(descriptors, (d) => d.actions);

    field.of = actionConfigs.map((config) => addField(copySchema(config)));

    field.options.insertMenu.groups = buildGroupsFromFeatureDescriptors(
      descriptors,
      (d) => d.actions.map((x) => x.name),
    );

    return [schema];
  }
}
