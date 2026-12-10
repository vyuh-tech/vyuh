import { defineField, defineType, SchemaTypeDefinition } from 'sanity';
import { BsCardImage as Icon } from 'react-icons/bs';
import {
  buildGroupsFromContentDescriptors,
  ContentDescriptor,
  ContentSchemaBuilder,
  SchemaItem,
} from '@vyuh/sanity-schema-core';
import { flatMap } from 'lodash-es';

export class DocumentDescriptor extends ContentDescriptor {
  static schemaType = 'vyuh.document';

  items: SchemaItem[];

  constructor(props: Partial<Omit<DocumentDescriptor, 'schemaType'>>) {
    super(DocumentDescriptor.schemaType, props);

    this.items = props.items ?? [];
  }
}

export class DocumentSchemaBuilder extends ContentSchemaBuilder {
  constructor() {
    super(DocumentDescriptor.schemaType);
  }

  private schema = defineType({
    name: 'vyuh.document',
    type: 'document',
    title: 'Document',
    icon: Icon,
    fields: [
      defineField({
        name: 'title',
        title: 'Title',
        type: 'string',
        validation: (Rule) => Rule.required(),
      }),
      defineField({
        name: 'identifier',
        title: 'Identifier',
        type: 'slug',
        validation: (Rule) => Rule.required(),
        options: {
          source: 'title',
          maxLength: 96,
        },
      }),
      defineField({
        name: 'description',
        title: 'Description',
        type: 'string',
      }),
      defineField({
        name: 'items',
        title: 'Items',
        type: 'array',
        validation: (Rule) => Rule.min(1),
        of: [],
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
        items: 'items',
      },
      prepare(selection) {
        const count = (selection.items ?? []).length;

        return {
          title: `Document (${selection.title})`,
          subtitle: `Items: ${count}`,
        };
      },
    },
  });

  build(descriptors: ContentDescriptor[]): SchemaTypeDefinition {
    const ds = descriptors as DocumentDescriptor[];

    // Items
    const allItems = flatMap(ds, (d) => d.items);

    const itemsField: any = this.schema.fields.find(
      (f: any) => f.name === 'items',
    );
    itemsField.of = allItems;
    itemsField.options.insertMenu.groups = buildGroupsFromContentDescriptors(
      descriptors,
      (d) => (d as DocumentDescriptor).items.map((x) => x.type),
    );

    return this.schema;
  }
}

export const documentDefaultLayout = defineType({
  name: `${DocumentDescriptor.schemaType}.layout.default`,
  type: 'object',
  title: 'Default',
  fields: [
    defineField({
      name: 'mode',
      title: 'Render Mode',
      description: 'Render as a single or a list of items',
      type: 'string',
      initialValue: 'single',
      options: {
        layout: 'radio',
        list: [
          { title: 'Single', value: 'single' },
          { title: 'List', value: 'list' },
        ],
      },
    }),
  ],
  preview: {
    select: {
      mode: 'mode',
    },
    prepare(selection) {
      return {
        title: 'Default Document Layout',
        subtitle: `Mode: ${selection.mode ?? 'single'}`,
      };
    },
  },
});
