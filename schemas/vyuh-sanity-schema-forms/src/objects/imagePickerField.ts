import { TfiImage as Icon } from 'react-icons/tfi';
import { ContentDescriptor } from '@vyuh/sanity-schema-core';
import { FormFieldBuilder, FormFieldDescriptor } from './formField';
import { defineField, SchemaTypeDefinition } from 'sanity';

export class ImagePickerFieldDescriptor extends FormFieldDescriptor {
  static schemaType = 'vyuh.formfield.imagePicker';

  constructor(props: Partial<FormFieldDescriptor> = {}) {
    super({ schemaType: ImagePickerFieldDescriptor.schemaType, ...props });
  }
}

export class ImagePickerFieldSchemaBuilder extends FormFieldBuilder {
  private fields = [
    defineField({
      name: 'maxImages',
      title: 'Max Images',
      description: 'Maximum number of images that can be selected',
      type: 'number',
      initialValue: 1,
      validation: (Rule: any) => Rule.required().integer().min(1),
    }),
  ];

  constructor() {
    super({
      schemaType: ImagePickerFieldDescriptor.schemaType,
      title: 'Image Picker Field',
      icon: Icon,
    });
  }

  build(descriptors: ContentDescriptor[]): SchemaTypeDefinition {
    const schema = super.build(descriptors) as any;

    schema.fields = schema.fields.concat(this.fields);

    return schema;
  }
}
