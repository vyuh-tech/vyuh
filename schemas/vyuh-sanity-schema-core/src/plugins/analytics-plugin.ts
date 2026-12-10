import { defineField, defineType, SchemaTypeDefinition } from 'sanity';
import { BsLightningCharge as Icon } from 'react-icons/bs';
import { FeatureDescriptor, PluginSchemaBuilder } from '../feature-descriptor';
import { flatMap, uniqueId } from 'lodash-es';
import { buildGroupsFromFeatureDescriptors } from './util';
import { copySchema } from './copy-schema';

export class AnalyticsPluginSchemaBuilder extends PluginSchemaBuilder {
  constructor() {
    super('analytics');
  }

  private schema = defineType({
    name: 'vyuh.analytics',
    type: 'object',
    title: 'Analytics',
    icon: Icon,
    fields: [
      defineField({
        name: 'identifier',
        title: 'Identifier',
        type: 'string',
        readOnly: true,
        initialValue: () => uniqueId(),
      }),
      defineField({
        name: 'contexts',
        type: 'array',
        title: 'Contexts',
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

    const field = schema.fields.find((f: any) => f.name === 'contexts');
    field.of = copySchema(flatMap(descriptors, (d) => d.analyticsContexts));
    field.options.insertMenu.groups = buildGroupsFromFeatureDescriptors(
      descriptors,
      (d) => d.analyticsContexts.map((x) => x.name),
    );

    return [schema];
  }
}
