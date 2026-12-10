import { MdTextFields as TextFieldIcon } from 'react-icons/md';
import { ContentDescriptor } from '@vyuh/sanity-schema-core';
import { FormFieldBuilder, FormFieldDescriptor } from './formField';
import { defineField, SchemaTypeDefinition } from 'sanity';

export class TextFieldDescriptor extends FormFieldDescriptor {
  static schemaType = 'vyuh.formfield.text';

  constructor(props: Partial<Omit<FormFieldDescriptor, 'schemaType'>> = {}) {
    super({ schemaType: TextFieldDescriptor.schemaType, ...props });
  }
}

export class TextFieldSchemaBuilder extends FormFieldBuilder {
  private fields = [
    defineField({
      name: 'isSecure',
      type: 'boolean',
      title: 'Secure',
      initialValue: false,
    }),
    defineField({
      name: 'mask',
      type: 'string',
      title: 'Formatter Mask',
      description: 'Text formatter mask for this field. Eg: #,##,###',
    }),
    defineField({
      name: 'maxLines',
      type: 'number',
      title: 'Max Lines',
      description: 'Maximum number of lines to allow in the text field',
      initialValue: 1,
      validation: (Rule: any) => Rule.integer().min(1).max(10),
    }),
    defineField({
      name: 'maxLength',
      type: 'number',
      title: 'Max Length',
      description: 'Maximum number of characters to allow in the text field',
      validation: (Rule: any) => Rule.integer().min(1),
    }),
  ];

  constructor() {
    super({
      schemaType: TextFieldDescriptor.schemaType,
      title: 'Text Field',
      icon: TextFieldIcon,
    });
  }

  build(descriptors: ContentDescriptor[]): SchemaTypeDefinition {
    const schema = super.build(descriptors) as any;

    schema.fields = schema.fields.concat(this.fields);

    return schema;
  }
}
