import { defineField, defineType, SchemaTypeDefinition } from 'sanity';
import {
  ContentDescriptor,
  ContentSchemaBuilder,
  DefaultFieldGroupName,
} from '@vyuh/sanity-schema-core';
import { MdOutlineAltRoute as RouteIcon } from 'react-icons/md';
import { RouteDescriptor } from './route';

export class ConditionalRouteDescriptor extends ContentDescriptor {
  static schemaType = 'vyuh.conditionalRoute';

  constructor(props: Partial<ConditionalRouteDescriptor>) {
    super(ConditionalRouteDescriptor.schemaType, props);
  }
}

const caseItem = defineType({
  name: 'caseItem',
  type: 'object',
  // @ts-ignore
  fields: [
    defineField({
      name: 'value',
      title: 'Value',
      type: 'string',
      validation: (Rule) => Rule.required(),
    }),
    defineField({
      name: 'item',
      title: 'Item',
      type: 'reference',
      weak: true,
      to: [
        { type: RouteDescriptor.schemaType },
        { type: ConditionalRouteDescriptor.schemaType },
      ],
      validation: (Rule) => Rule.required(),
    }),
  ],
  preview: {
    select: {
      title: 'value',
      item: 'item',
    },
    prepare(selection) {
      return {
        title: selection.title,
        subtitle: selection.item?._ref ?? '---',
      };
    },
  },
});

export class ConditionalRouteSchemaBuilder extends ContentSchemaBuilder {
  constructor() {
    super(ConditionalRouteDescriptor.schemaType);
  }

  private schema = defineType({
    name: ConditionalRouteDescriptor.schemaType,
    title: 'Conditional Route',
    type: 'document',
    icon: RouteIcon,
    fields: [
      defineField({
        name: 'title',
        title: 'Title',
        type: 'string',
        group: DefaultFieldGroupName.main,
      }),
      defineField({
        name: 'path',
        title: 'Path',
        type: 'string',
        group: DefaultFieldGroupName.main,
      }),
      defineField({
        title: 'Category',
        name: 'category',
        type: 'reference',
        to: [{ type: 'vyuh.category' }],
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
        title: 'Cases',
        name: 'cases',
        type: 'array',
        // @ts-ignore
        of: [caseItem],
        group: DefaultFieldGroupName.main,
      }),
    ],
    preview: {
      select: {
        title: 'title',
        subtitle: 'path',
      },
    },
  });

  build(descriptors: ContentDescriptor[]): SchemaTypeDefinition {
    return this.schema;
  }
}
