import { RxSwitch as Icon } from 'react-icons/rx';
import { ContentDescriptor } from '@vyuh/sanity-schema-core';
import { FormFieldBuilder, FormFieldDescriptor } from './formField';
import { SchemaTypeDefinition } from 'sanity';

export class SwitchFieldDescriptor extends FormFieldDescriptor {
  static schemaType = 'vyuh.formfield.switch';

  constructor(props: Partial<FormFieldDescriptor> = {}) {
    super({ schemaType: SwitchFieldDescriptor.schemaType, ...props });
  }
}

export class SwitchFieldSchemaBuilder extends FormFieldBuilder {
  private fields = [];

  constructor() {
    super({
      schemaType: SwitchFieldDescriptor.schemaType,
      title: 'Switch Field',
      icon: Icon,
    });
  }

  build(descriptors: ContentDescriptor[]): SchemaTypeDefinition {
    const schema = super.build(descriptors) as any;

    schema.fields = schema.fields.concat(this.fields);

    return schema;
  }
}
