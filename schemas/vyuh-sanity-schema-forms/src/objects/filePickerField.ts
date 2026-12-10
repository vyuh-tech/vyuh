import { TfiFile as Icon } from 'react-icons/tfi';
import { ContentDescriptor } from '@vyuh/sanity-schema-core';
import { FormFieldBuilder, FormFieldDescriptor } from './formField';
import { defineField, SchemaTypeDefinition } from 'sanity';

export class FilePickerFieldDescriptor extends FormFieldDescriptor {
  static schemaType = 'vyuh.formfield.filePicker';

  constructor(props: Partial<FormFieldDescriptor> = {}) {
    super({ schemaType: FilePickerFieldDescriptor.schemaType, ...props });
  }
}

export class FilePickerFieldSchemaBuilder extends FormFieldBuilder {
  private fields = [
    defineField({
      name: 'allowedExtensions',
      title: 'Allowed File Extensions',
      description: 'List of supported file extensions',
      type: 'array',
      of: [{ type: 'string' }],
      initialValue: [],
      validation: (Rule: any) => Rule.required().length(1),
    }),
  ];

  constructor() {
    super({
      schemaType: FilePickerFieldDescriptor.schemaType,
      title: 'File Picker Field',
      icon: Icon,
    });
  }

  build(descriptors: ContentDescriptor[]): SchemaTypeDefinition {
    const schema = super.build(descriptors) as any;

    schema.fields = schema.fields.concat(this.fields);

    return schema;
  }
}
