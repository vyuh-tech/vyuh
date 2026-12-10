import { FormFieldBuilder, FormFieldDescriptor } from './formField';
import { PiPlugsConnected as Icon } from 'react-icons/pi';
import { ContentDescriptor } from '@vyuh/sanity-schema-core/dist';
import { defineField, SchemaTypeDefinition } from 'sanity';

export class DependencyFieldDescriptor extends FormFieldDescriptor {
  static schemaType = 'vyuh.formfield.dependency';

  constructor(props: Partial<FormFieldDescriptor> = {}) {
    super({ schemaType: DependencyFieldDescriptor.schemaType, ...props });
  }
}

export class DependencyFieldSchemaBuilder extends FormFieldBuilder {
  private fields = [
    defineField({
      name: 'dependencies',
      title: 'Dependencies',
      description: 'The names of the fields that this field depends on',
      type: 'array',
      of: [{ type: 'string' }],
      validation: (Rule) => Rule.required().min(1),
    }),
  ];

  constructor() {
    super({
      schemaType: DependencyFieldDescriptor.schemaType,
      title: 'Dependency Field',
      icon: Icon,
    });
  }

  build(descriptors: ContentDescriptor[]): SchemaTypeDefinition {
    const schema = super.build(descriptors) as any;

    schema.fields = schema.fields.concat(this.fields);

    return schema;
  }
}
