import { defineField, defineType, SchemaTypeDefinition } from 'sanity';
import {
  buildGroupsFromContentDescriptors,
  ContentDescriptor,
  ContentSchemaBuilder,
  DefaultFieldGroupName,
  SchemaItem,
} from '@vyuh/sanity-schema-core';
import { flatMap } from 'lodash-es';
import {
  TfiLayoutAccordionMerged as Icon,
  TfiLayoutCtaLeft as ItemIcon,
} from 'react-icons/tfi';

export class AccordionDescriptor extends ContentDescriptor {
  static schemaType = 'vyuh.accordion';

  items: SchemaItem[];

  constructor(props: Partial<AccordionDescriptor>) {
    super(AccordionDescriptor.schemaType, props);

    this.items = props.items ?? [];
  }
}

const accordionItem: SchemaTypeDefinition = defineType({
  name: `${AccordionDescriptor.schemaType}.item`,
  title: 'Accordion Item',
  type: 'object',
  icon: ItemIcon,
  fields: [
    defineField({
      name: 'title',
      title: 'Title',
      type: 'string',
    }),
    defineField({
      name: 'content',
      title: 'Content',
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
  preview: {
    select: {
      title: 'title',
      content: 'content',
    },
    prepare(selection) {
      return {
        title: `Accordion Item (${selection.title ?? '---'})`,
        subtitle: `Content Items: ${selection.content?.length ?? 0}`,
      };
    },
  },
});

export class AccordionSchemaBuilder extends ContentSchemaBuilder {
  private schema = defineType({
    type: 'object',
    name: AccordionDescriptor.schemaType,
    title: 'Accordion',
    icon: Icon,
    fields: [
      defineField({
        name: 'title',
        title: 'Title',
        type: 'string',
        group: DefaultFieldGroupName.main,
      }),
      defineField({
        name: 'description',
        title: 'Description',
        type: 'string',
        group: DefaultFieldGroupName.main,
      }),
      defineField({
        name: 'items',
        title: 'Items',
        type: 'array',
        of: [accordionItem as any],
        group: DefaultFieldGroupName.main,
      }),
    ],
    preview: {
      select: {
        title: 'title',
        items: 'items',
      },
      prepare(selection: any) {
        return {
          title: `Accordion (${selection.title ?? '---'})`,
          subtitle: `Items: ${(selection.items ?? []).length}`,
        };
      },
    },
  });

  constructor() {
    super(AccordionDescriptor.schemaType);
  }

  build(descriptors: ContentDescriptor[]): SchemaTypeDefinition {
    const ds = descriptors as AccordionDescriptor[];
    const allItems = flatMap(ds, (d) => d.items);

    const itemsField: any = this.schema.fields.find(
      (f: any) => f.name === 'items',
    );
    const contentField = itemsField.of[0].fields.find(
      (f: any) => f.name === 'content',
    );
    contentField.of = allItems;
    contentField.options.insertMenu.groups = buildGroupsFromContentDescriptors(
      descriptors,
      (d) => (d as AccordionDescriptor).items.map((x) => x.type),
    );

    return this.schema;
  }
}
