import { defineField, defineType, SchemaTypeDefinition } from 'sanity';
import {
  ContentDescriptor,
  ContentSchemaBuilder,
  DefaultFieldGroupName,
} from '@vyuh/sanity-schema-core';
import { BsCardImage as Icon } from 'react-icons/bs';
import { PortableTextDescriptor } from './portable-text';

export class CardDescriptor extends ContentDescriptor {
  static schemaType = 'vyuh.card';

  constructor(props: Partial<ContentDescriptor>) {
    super(CardDescriptor.schemaType, props);
  }
}

export class CardSchemaBuilder extends ContentSchemaBuilder {
  private schema: SchemaTypeDefinition = defineType({
    type: 'object',
    name: CardDescriptor.schemaType,
    title: 'Card',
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
        name: 'content',
        title: 'Portable Text Content',
        type: PortableTextDescriptor.schemaType,
        group: DefaultFieldGroupName.main,
        options: {
          collapsed: true,
          collapsible: true,
        },
      }),
      defineField({
        name: 'image',
        title: 'Image',
        type: 'image',
        options: {
          metadata: ['lqip', 'blurhash'],
        },
        group: DefaultFieldGroupName.main,
      }),
      defineField({
        name: 'action',
        title: 'Action',
        type: 'vyuh.action',
        group: DefaultFieldGroupName.main,
      }),
      defineField({
        name: 'secondaryAction',
        title: 'Secondary Action',
        type: 'vyuh.action',
        group: DefaultFieldGroupName.main,
      }),
      defineField({
        name: 'tertiaryAction',
        title: 'Tertiary Action',
        type: 'vyuh.action',
        group: DefaultFieldGroupName.main,
      }),
    ],
    preview: {
      select: {
        title: 'title',
        subtitle: 'description',
        media: 'image',
      },
      prepare(selection) {
        return {
          title: `Card (${selection.title ?? '---'})`,
          subtitle: selection.subtitle,
          media: selection.media,
        };
      },
    },
  });

  constructor() {
    super(CardDescriptor.schemaType);
  }

  build(descriptors: ContentDescriptor[]): SchemaTypeDefinition {
    return this.schema;
  }
}

export const defaultCardLayout = defineType({
  name: `${CardDescriptor.schemaType}.layout.default`,
  title: 'Default',
  type: 'object',
  fields: [
    defineField({
      name: 'maxDescriptionLines',
      title: 'Maximum Lines for Description',
      type: 'number',
      initialValue: 2,
    }),
  ],
  preview: {
    select: {
      maxDescriptionLines: 'maxDescriptionLines',
    },
    prepare(selection) {
      return {
        title: 'Default',
        subtitle: `Max Description Lines: ${selection.maxDescriptionLines ?? 2}`,
      };
    },
  },
});

export const buttonCardLayout = defineType({
  name: `${CardDescriptor.schemaType}.layout.button`,
  title: 'Button',
  type: 'object',
  fields: [
    defineField({
      name: 'buttonType',
      title: 'Button Type',
      type: 'string',
      initialValue: 'filled',
      options: {
        list: [
          { title: 'Filled', value: 'filled' },
          { title: 'Outlined', value: 'outlined' },
          { title: 'Text', value: 'text' },
        ],
      },
    }),
    defineField({
      name: 'isStretched',
      title: 'Is Stretched',
      type: 'boolean',
      initialValue: false,
    }),
  ],
  preview: {
    select: {
      buttonType: 'buttonType',
      isStretched: 'isStretched',
    },
    prepare(selection) {
      return {
        title: 'Button',
        subtitle: `Type: ${selection.buttonType ?? 'filled'} | Stretched: ${selection.isStretched ?? false}`,
      };
    },
  },
});
