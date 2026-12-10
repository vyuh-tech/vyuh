import { FormFieldBuilder, FormFieldDescriptor } from './formField';
import { RxSlider as Icon } from 'react-icons/rx';
import { defineField, SchemaTypeDefinition } from 'sanity';
import { ContentDescriptor } from '@vyuh/sanity-schema-core';

export class RangeSliderFieldDescriptor extends FormFieldDescriptor {
  static schemaType = 'vyuh.formfield.rangeSlider';

  constructor(props: Partial<FormFieldDescriptor> = {}) {
    super({ schemaType: RangeSliderFieldDescriptor.schemaType, ...props });
  }
}

export class RangeSliderFieldSchemaBuilder extends FormFieldBuilder {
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
      schemaType: RangeSliderFieldDescriptor.schemaType,
      title: 'RangeSlider Field',
      icon: Icon,
    });
  }

  build(descriptors: ContentDescriptor[]): SchemaTypeDefinition {
    const schema = super.build(descriptors) as any;

    schema.fields = schema.fields.concat(this.fields);

    return schema;
  }
}
