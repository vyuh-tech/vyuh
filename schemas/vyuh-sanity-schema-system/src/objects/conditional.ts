import {
  buildGroupsFromContentDescriptors,
  ContentDescriptor,
  ContentSchemaBuilder,
  DefaultFieldGroupName,
  SchemaItem,
} from '@vyuh/sanity-schema-core';
import { defineField, defineType, SchemaTypeDefinition } from 'sanity';
import { flatMap } from 'lodash-es';
import { IoMdGitBranch as Icon } from 'react-icons/io';

const caseItem: SchemaTypeDefinition = defineType({
  name: 'caseItem',
  type: 'object',
  // @ts-ignore
  fields: [
    defineField({
      name: 'value',
      title: 'Value',
      type: 'string',
    }),
    defineField({
      name: 'item',
      title: 'Item',
      type: 'array',
      of: [],
      validation: (Rule) => Rule.length(1),
      options: {
        insertMenu: {
          groups: [],
        },
      },
    }),
  ],
});

export class ConditionalDescriptor extends ContentDescriptor {
  static schemaType = 'vyuh.conditional';

  items: SchemaItem[];

  constructor(props: Partial<ConditionalDescriptor>) {
    super(ConditionalDescriptor.schemaType, props);

    this.items = props.items ?? [];
  }
}

export class ConditionalSchemaBuilder extends ContentSchemaBuilder {
  private schema = defineType({
    name: ConditionalDescriptor.schemaType,
    title: 'Conditional',
    type: 'object',
    icon: Icon,
    fields: [
      defineField({
        name: 'title',
        title: 'Title',
        type: 'string',
        group: DefaultFieldGroupName.main,
      }),
      defineField({
        name: 'condition',
        title: 'Condition',
        type: 'vyuh.condition',
        group: DefaultFieldGroupName.main,
      }),
      defineField({
        name: 'defaultCase',
        title: 'Default Case',
        description: 'Default case to use when the condition evaluation fails',
        type: 'string',
        group: DefaultFieldGroupName.main,
      }),
      defineField({
        name: 'cases',
        title: 'Cases',
        type: 'array',
        // @ts-ignore
        of: [caseItem],
        group: DefaultFieldGroupName.main,
      }),
      defineField({
        name: 'showPending',
        title: 'Show Pending Indicator',
        description:
          'Show a pending indicator when the condition is being evaluated',
        type: 'boolean',
        initialValue: false,
        group: DefaultFieldGroupName.main,
      }),
    ],
    preview: {
      select: {
        title: 'title',
        condition: 'condition',
        cases: 'cases',
        defaultCase: 'defaultCase',
      },
      prepare(props) {
        const cases = props.cases ?? [];
        const defaultCase = props.defaultCase ?? '---';
        const conditionType = props.condition.configuration[0]?._type ?? '---';

        return {
          title: `Conditional (${props.title ?? '---'})`,
          subtitle: `Type: ${conditionType} | Cases: ${cases.length} | Default Case: ${defaultCase}`,
        };
      },
    },
  });

  constructor() {
    super(ConditionalDescriptor.schemaType);
  }

  build(descriptors: ContentDescriptor[]): SchemaTypeDefinition {
    const ds = descriptors as ConditionalDescriptor[];

    const schema: any = this.schema;

    const casesField = schema.fields.find((x: any) => x.name === 'cases');
    const itemField = casesField.of[0].fields.find(
      (x: any) => x.name === 'item',
    );

    itemField.of = flatMap(ds, (d) => d.items);
    itemField.options.insertMenu.groups = buildGroupsFromContentDescriptors(
      descriptors,
      (d) => (d as ConditionalDescriptor).items.map((x) => x.type),
    );

    return schema;
  }
}
