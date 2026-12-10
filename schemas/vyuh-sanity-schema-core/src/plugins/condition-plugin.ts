import { defineField, defineType, SchemaTypeDefinition } from 'sanity';
import { BsSignpostSplit as Icon } from 'react-icons/bs';
import { FeatureDescriptor, PluginSchemaBuilder } from '../feature-descriptor';
import { flatMap } from 'lodash-es';
import { buildGroupsFromFeatureDescriptors } from './util';
import { copySchema } from './copy-schema';

export class ConditionPluginSchemaBuilder extends PluginSchemaBuilder {
  constructor() {
    super('condition');
  }

  private schema = defineType({
    name: 'vyuh.condition',
    type: 'object',
    title: 'Condition',
    icon: Icon,
    fields: [
      defineField({
        name: 'configuration',
        type: 'array',
        title: 'Configuration',
        of: [],
        validation: (Rule) => Rule.max(1),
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

    const field = schema.fields.find((f: any) => f.name === 'configuration');
    field.of = copySchema(flatMap(descriptors, (d) => d.conditions));
    field.options.insertMenu.groups = buildGroupsFromFeatureDescriptors(
      descriptors,
      (d) => d.conditions.map((x) => x.name),
    );

    return [schema];
  }
}
