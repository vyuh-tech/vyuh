import { TfiCheckBox as Icon } from 'react-icons/tfi';
import { ContentDescriptor } from '@vyuh/sanity-schema-core';
import { FormFieldBuilder, FormFieldDescriptor } from './formField';
import { defineField, SchemaTypeDefinition } from 'sanity';

export class CheckboxFieldDescriptor extends FormFieldDescriptor {
  static schemaType = 'vyuh.formfield.checkbox';

  constructor(props: Partial<FormFieldDescriptor> = {}) {
    super({ schemaType: CheckboxFieldDescriptor.schemaType, ...props });
  }
}

export class CheckboxFieldSchemaBuilder extends FormFieldBuilder {
  private fields = [
    defineField({
      name: 'tristate',
      title: 'Has Tristate values',
      description: 'Can have a true, false or null value',
      type: 'boolean',
    }),
  ];

  constructor() {
    super({
      schemaType: CheckboxFieldDescriptor.schemaType,
      title: 'Checkbox Field',
      icon: Icon,
    });
  }

  build(descriptors: ContentDescriptor[]): SchemaTypeDefinition {
    const schema = super.build(descriptors) as any;

    schema.fields = schema.fields.concat(this.fields);

    return schema;
  }
}
