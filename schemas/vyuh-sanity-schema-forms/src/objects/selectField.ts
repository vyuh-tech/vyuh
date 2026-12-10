import {
  TfiLineDouble as ItemIcon,
  TfiViewList as Icon,
} from 'react-icons/tfi';
import { ContentDescriptor } from '@vyuh/sanity-schema-core';
import { FormFieldBuilder, FormFieldDescriptor } from './formField';
import { defineField, defineType, SchemaTypeDefinition } from 'sanity';

export class SelectFieldDescriptor extends FormFieldDescriptor {
  static schemaType = 'vyuh.formfield.select';

  constructor(props: Partial<FormFieldDescriptor> = {}) {
    super({ schemaType: SelectFieldDescriptor.schemaType, ...props });
  }
}

export class SelectFieldSchemaBuilder extends FormFieldBuilder {
  // @ts-ignore
  private option: SchemaTypeDefinition = defineType({
    name: `${SelectFieldDescriptor.schemaType}.option`,
    type: 'object',
    title: 'Option',
    icon: ItemIcon,
    fields: [
      defineField({
        name: 'title',
        title: 'Title',
        type: 'string',
      }),
      defineField({
        name: 'value',
        title: 'Value',
        type: 'string',
      }),
    ],
    preview: {
      select: {
        title: 'title',
        subtitle: 'value',
      },
    },
  });

  // @ts-ignore
  private optionGroup: SchemaTypeDefinition = defineType({
    name: `${SelectFieldDescriptor.schemaType}.optionGroup`,
    type: 'object',
    title: 'Option Group',
    icon: ItemIcon,
    fields: [
      defineField({
        name: 'title',
        title: 'Title',
        type: 'string',
      }),
      defineField({
        name: 'options',
        title: 'Options',
        type: 'array',
        // @ts-ignore
        of: [this.option],
      }),
    ],
    preview: {
      select: {
        title: 'title',
        options: 'options',
      },
      prepare({ title, options }) {
        return {
          title,
          subtitle: `Options: ${options.length}`,
        };
      },
    },
  });

  private fields = [
    defineField({
      name: 'allowMultiple',
      title: 'Allow Multiple',
      description: 'Allow selecting more than one option',
      type: 'boolean',
    }),
    defineField({
      name: 'options',
      title: 'Options',
      description: 'List of options from which to pick',
      type: 'array',
      of: [
        // @ts-ignore
        this.option,
        // @ts-ignore
        this.optionGroup,
      ],
    }),
  ];

  constructor() {
    super({
      schemaType: SelectFieldDescriptor.schemaType,
      title: 'Select Field',
      icon: Icon,
    });
  }

  build(descriptors: ContentDescriptor[]): SchemaTypeDefinition {
    const schema = super.build(descriptors) as any;

    schema.fields = schema.fields.concat(this.fields);

    return schema;
  }
}

export const defaultSelectLayout = defineType({
  name: `${SelectFieldDescriptor.schemaType}.layout.default`,
  title: 'Default',
  type: 'object',
  fields: [
    defineField({
      name: 'displayType',
      title: 'Display Type',
      type: 'string',
      options: {
        list: [
          { value: 'plain', title: 'Plain' },
          { value: 'radio', title: 'Radio' },
          { value: 'checkbox', title: 'Checkbox' },
          { value: 'chip', title: 'Chip' },
        ],
      },
    }),
  ],
  preview: {
    select: {
      displayType: 'displayType',
    },
    prepare({ displayType }) {
      return {
        title: 'Default',
        subtitle: displayType,
      };
    },
  },
});

export const selectDialogLayout = defineType({
  name: `${SelectFieldDescriptor.schemaType}.layout.dialog`,
  title: 'Dialog',
  type: 'object',
  fields: [
    defineField({
      name: 'searchable',
      title: 'Searchable',
      description: 'Allow searching for options',
      type: 'boolean',
      initialValue: false,
    }),
  ],
  preview: {
    select: {
      searchable: 'searchable',
    },
    prepare({ searchable }) {
      return {
        title: 'Dialog',
        subtitle: `Searchable: ${searchable ?? false}`,
      };
    },
  },
});
