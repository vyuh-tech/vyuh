import { ContentDescriptor } from '@vyuh/sanity-schema-core';
import { defineField, SchemaTypeDefinition } from 'sanity';
import { FormFieldBuilder, FormFieldDescriptor } from './formField';
import { MdCalendarMonth as Icon } from 'react-icons/md';

export class DateTimeFieldDescriptor extends FormFieldDescriptor {
  static schemaType = 'vyuh.formfield.datetime';

  constructor(props: Partial<FormFieldDescriptor> = {}) {
    super({ schemaType: DateTimeFieldDescriptor.schemaType, ...props });
  }
}

export class DateTimeFieldSchemaBuilder extends FormFieldBuilder {
  private fields = [
    defineField({
      name: 'selectionType',
      title: 'Selection Type',
      type: 'string',
      options: {
        list: [
          { value: 'time', title: 'Time' },
          { value: 'date', title: 'Date' },
          { value: 'dateTime', title: 'Date & Time' },
        ],
      },
    }),
  ];

  constructor() {
    super({
      schemaType: DateTimeFieldDescriptor.schemaType,
      title: 'DateTime Field',
      icon: Icon,
    });
  }

  build(descriptors: ContentDescriptor[]): SchemaTypeDefinition {
    const schema = super.build(descriptors) as any;
    schema.fields = schema.fields.concat(this.fields);
    return this.schema;
  }
}
