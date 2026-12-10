import {
  ContentDescriptor,
  ContentSchemaBuilder,
  DefaultFieldGroupName,
} from '@vyuh/sanity-schema-core';
import { defineField, defineType, Schema, SchemaTypeDefinition } from 'sanity';
import { MdKeyboard as Icon } from 'react-icons/md';
import React from 'react';
import { flatMap } from 'lodash-es';

export abstract class FormFieldDescriptor extends ContentDescriptor {
  validations: SchemaTypeDefinition[] = [];

  protected constructor(
    props: Partial<FormFieldDescriptor> & {
      schemaType: string;
    },
  ) {
    super(props.schemaType, props);

    this.validations = props.validations ?? [];
  }
}

// @ts-ignore
export abstract class FormFieldBuilder extends ContentSchemaBuilder {
  title: string;
  icon: React.ComponentType | React.ReactNode;

  protected schema: SchemaTypeDefinition = defineType({
    type: 'object',
    name: '', // Set in build()
    title: '', // Set in build()
    icon: Icon, // Set in build()
    fields: [
      defineField({
        name: 'name',
        title: 'Field Name',
        description:
          'The name of the field, which can be used to identify the field in your code.',
        type: 'string',
        validation: (Rule: any) => Rule.required(),
        group: DefaultFieldGroupName.main,
      }),
      defineField({
        name: 'title',
        title: 'Title',
        type: 'string',
        validation: (Rule: any) => Rule.required(),
        group: DefaultFieldGroupName.main,
      }),
      defineField({
        name: 'placeholder',
        title: 'Placeholder',
        description: 'Placeholder text to give some hint to the user',
        type: 'string',
        group: DefaultFieldGroupName.main,
      }),
      defineField({
        name: 'help',
        title: 'Help',
        description: 'Helper text to guide the user',
        type: 'string',
        group: DefaultFieldGroupName.main,
      }),
      defineField({
        name: 'validations',
        title: 'Validations',
        type: 'array',
        of: [],
        group: DefaultFieldGroupName.main,
      }),
    ],
  });

  protected constructor(props: {
    schemaType: string;
    title: string;
    icon: React.ComponentType | React.ReactNode;
  }) {
    super(props.schemaType);

    this.title = props.title;
    this.icon = props.icon;
  }

  // @ts-ignore
  build(descriptors: ContentDescriptor[]): SchemaTypeDefinition {
    const fds = descriptors as FormFieldDescriptor[];
    const allValidations = flatMap(fds, (d) => d.validations);

    const schema: any = this.schema;
    schema.name = this.schemaType;
    schema.title = this.title;
    schema.icon = this.icon;

    const field: any = schema.fields.find(
      (f: Schema) => f.name === 'validations',
    );
    field.of = allValidations;

    return schema;
  }
}
