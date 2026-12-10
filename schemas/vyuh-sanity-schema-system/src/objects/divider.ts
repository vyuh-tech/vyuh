import { defineField, defineType, SchemaTypeDefinition } from 'sanity';
import { AiOutlineLine as Icon } from 'react-icons/ai';
import {
  ContentDescriptor,
  ContentSchemaBuilder,
} from '@vyuh/sanity-schema-core';

export class DividerDescriptor extends ContentDescriptor {
  static schemaType = 'vyuh.divider';

  constructor(props: Partial<ContentDescriptor> = {}) {
    super(DividerDescriptor.schemaType, props);
  }
}

export class DividerContentBuilder extends ContentSchemaBuilder {
  private schema = defineType({
    name: DividerDescriptor.schemaType,
    title: 'Divider',
    type: 'object',
    icon: Icon,
    fields: [
      defineField({
        name: 'thickness',
        title: 'Thickness',
        type: 'number',
      }),
      defineField({
        name: 'indent',
        title: 'Indent',
        type: 'number',
      }),
    ],
    preview: {
      select: {
        thickness: 'thickness',
        indent: 'indent',
      },
      prepare: ({ thickness, indent }: any) => {
        const thicknessDisplay = thickness ? thickness : 'Default';
        const indentDisplay = indent ? indent : 'Default';

        return {
          title: 'Divider',
          subtitle: `Thickness: ${thicknessDisplay} | Indent: ${indentDisplay}`,
        };
      },
    },
  });

  constructor() {
    super(DividerDescriptor.schemaType);
  }

  build(descriptors: ContentDescriptor[]): SchemaTypeDefinition {
    return this.schema;
  }
}
