import { FaPhone as Icon } from 'react-icons/fa6';
import { ContentDescriptor } from '@vyuh/sanity-schema-core';
import { FormFieldBuilder, FormFieldDescriptor } from './formField';
import { SchemaTypeDefinition } from 'sanity';

export class PhoneNumberFieldDescriptor extends FormFieldDescriptor {
  static schemaType = 'vyuh.formfield.phoneNumber';

  constructor(props: Partial<FormFieldDescriptor> = {}) {
    super({ schemaType: PhoneNumberFieldDescriptor.schemaType, ...props });
  }
}

export class PhoneNumberFieldSchemaBuilder extends FormFieldBuilder {
  private fields = [];

  constructor() {
    super({
      schemaType: PhoneNumberFieldDescriptor.schemaType,
      title: 'Phone Number Field',
      icon: Icon,
    });
  }

  build(descriptors: ContentDescriptor[]): SchemaTypeDefinition {
    const schema = super.build(descriptors) as any;

    schema.fields = schema.fields.concat(this.fields);

    return schema;
  }
}
