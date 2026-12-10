import { defineField, defineType, SchemaTypeDefinition } from 'sanity';
import {
  buildGroupsFromContentDescriptors,
  ContentDescriptor,
  ContentSchemaBuilder,
  DefaultFieldGroupName,
  SchemaItem,
} from '@vyuh/sanity-schema-core';
import { flatMap } from 'lodash-es';
import { HiOutlineRectangleGroup as Icon } from 'react-icons/hi2';

export class GroupDescriptor extends ContentDescriptor {
  static schemaType = 'vyuh.group';

  items: SchemaItem[];

  constructor(props: Partial<GroupDescriptor>) {
    super(GroupDescriptor.schemaType, props);

    this.items = props.items ?? [];
  }
}

export class GroupSchemaBuilder extends ContentSchemaBuilder {
  private schema = defineType({
    type: 'object',
    name: GroupDescriptor.schemaType,
    title: 'Group',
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
        of: [],
        group: DefaultFieldGroupName.main,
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
        description: 'description',
      },
      prepare({ title, description, items }) {
        return {
          title: `Group (${title ?? '---'})`,
          subtitle: `Items: ${(items ?? []).length} | Description: ${description ?? '---'}`,
        };
      },
    },
  });

  constructor() {
    super(GroupDescriptor.schemaType);
  }

  build(descriptors: ContentDescriptor[]): SchemaTypeDefinition {
    const ds = descriptors as GroupDescriptor[];
    const allItems = flatMap(ds, (d) => d.items);

    const itemsField: any = this.schema.fields.find((f) => f.name === 'items');
    itemsField.of = allItems;
    itemsField.options.insertMenu.groups = buildGroupsFromContentDescriptors(
      descriptors,
      (d) => (d as GroupDescriptor).items.map((x) => x.type),
    );

    return this.schema;
  }
}

export const carouselLayoutConfiguration: SchemaTypeDefinition = defineType({
  name: `${GroupDescriptor.schemaType}.layout.carousel`,
  type: 'object',
  title: 'Carousel',
  fields: [
    defineField({
      name: 'viewportFraction',
      title: 'Viewport Fraction',
      description: 'Max-width of an item as a fraction of the viewport',
      type: 'number',
      initialValue: 0.75,
      options: {
        list: [
          { title: '0.25', value: 0.25 },
          { title: '0.5', value: 0.5 },
          { title: '0.75', value: 0.75 },
          { title: '0.9', value: 0.9 },
          { title: '1.0', value: 1.0 },
        ],
      },
    }),
  ],
  preview: {
    select: {
      viewportFraction: 'viewportFraction',
    },
    prepare({ viewportFraction }) {
      return {
        title: 'Carousel',
        subtitle: `Viewport Fraction: ${viewportFraction ?? '---'}`,
      };
    },
  },
});

export const gridLayoutConfiguration: SchemaTypeDefinition = defineType({
  name: `${GroupDescriptor.schemaType}.layout.grid`,
  type: 'object',
  title: 'Grid',
  fields: [
    defineField({
      name: 'columns',
      title: 'Columns',
      type: 'number',
      validation: (Rule) => Rule.min(1).max(6).required(),
      initialValue: 2,
    }),
    defineField({
      name: 'scrollable',
      title: 'Scrollable',
      type: 'boolean',
      initialValue: false,
    }),
    defineField({
      name: 'aspectRatio',
      title: 'Aspect Ratio',
      type: 'number',
      options: {
        list: [
          { title: '1:1', value: 1.0 },
          { title: '4:3', value: 1.33 },
          { title: '3:4', value: 0.75 },
          { title: '2:3', value: 0.67 },
          { title: '2:1', value: 2.0 },
          { title: '1:2', value: 0.5 },
          { title: '3:2', value: 1.5 },
        ],
      },
      initialValue: 1.0,
    }),
  ],
  preview: {
    select: {
      columns: 'columns',
      aspectRatio: 'aspectRatio',
      scrollable: 'scrollable',
    },
    prepare({ columns, aspectRatio, scrollable }) {
      return {
        title: 'Grid',
        subtitle: `Columns: ${columns} | Aspect Ratio: ${aspectRatio} | Scrollable: ${scrollable ? 'Yes' : 'No'}`,
      };
    },
  },
});

export const listLayoutConfiguration: SchemaTypeDefinition = defineType({
  name: `${GroupDescriptor.schemaType}.layout.list`,
  type: 'object',
  title: 'List',
  fields: [
    defineField({
      name: 'percentHeight',
      title: 'Percent Height of Screen',
      type: 'number',
      initialValue: 0.5,
      options: {
        list: [
          { title: '25%', value: 0.2 },
          { title: '50%', value: 0.5 },
          { title: '75%', value: 0.75 },
          { title: '80%', value: 0.8 },
          { title: '90%', value: 0.9 },
          { title: '100%', value: 1.0 },
        ],
      },
    }),
  ],
  preview: {
    select: {
      percentHeight: 'percentHeight',
    },
    prepare(props) {
      return {
        title: 'Vertical List',
        subtitle: `Percent Height: ${props.percentHeight ?? '---'}`,
      };
    },
  },
});
