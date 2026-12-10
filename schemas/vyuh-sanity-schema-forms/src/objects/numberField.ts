import { FormFieldBuilder, FormFieldDescriptor } from './formField';
import { MdNumbers as Icon } from 'react-icons/md';

export class NumberFieldDescriptor extends FormFieldDescriptor {
  static schemaType = 'vyuh.formfield.number';

  constructor(props: Partial<FormFieldDescriptor> = {}) {
    super({ schemaType: NumberFieldDescriptor.schemaType, ...props });
  }
}

export class NumberFieldSchemaBuilder extends FormFieldBuilder {
  constructor() {
    super({
      schemaType: NumberFieldDescriptor.schemaType,
      title: 'Number Field',
      icon: Icon,
    });
  }
}
