import { FormFieldBuilder, FormFieldDescriptor } from './formField';
import { RxSlider as Icon } from 'react-icons/rx';
import { defineField, SchemaTypeDefinition } from 'sanity';
import { ContentDescriptor } from '@vyuh/sanity-schema-core';

export class SliderFieldDescriptor extends FormFieldDescriptor {
  static schemaType = 'vyuh.formfield.slider';

  constructor(props: Partial<FormFieldDescriptor> = {}) {
    super({ schemaType: SliderFieldDescriptor.schemaType, ...props });
  }
}

export class SliderFieldSchemaBuilder extends FormFieldBuilder {
  private fields = [
    defineField({
      title: 'Minimum Value',
      name: 'min',
      type: 'number',
      initialValue: 0,
      validation: (Rule) => Rule.required(),
    }),

    defineField({
      title: 'Maximum Value',
      name: 'max',
      type: 'number',
      initialValue: 10,
      validation: (Rule) => Rule.required(),
    }),

    defineField({
      title: 'Divisions',
      name: 'divisions',
      type: 'number',
      initialValue: 10,
      validation: (Rule) => Rule.required(),
    }),
  ];

  constructor() {
    super({
      schemaType: SliderFieldDescriptor.schemaType,
      title: 'Slider Field',
      icon: Icon,
    });
  }

  build(descriptors: ContentDescriptor[]): SchemaTypeDefinition {
    const schema = super.build(descriptors) as any;

    schema.fields = schema.fields.concat(this.fields);

    return schema;
  }
}
