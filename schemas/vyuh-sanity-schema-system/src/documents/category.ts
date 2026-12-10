import { defineField, defineType, SchemaTypeDefinition } from 'sanity';
import { BiCategory as Icon } from 'react-icons/bi';
import {
  ContentDescriptor,
  ContentSchemaBuilder,
} from '@vyuh/sanity-schema-core';

export class CategoryDescriptor extends ContentDescriptor {
  static schemaType = 'vyuh.category';

  constructor(props: Partial<Omit<CategoryDescriptor, 'schemaType'>>) {
    super(CategoryDescriptor.schemaType, props);
  }
}

export class CategorySchemaBuilder extends ContentSchemaBuilder {
  private schema = defineType({
    name: 'vyuh.category',
    title: 'Category',
    type: 'document',
    icon: Icon,
    fields: [
      defineField({
        name: 'identifier',
        title: 'Identifier',
        type: 'string',
        validation: (Rule) => Rule.required(),
      }),
      defineField({
        name: 'title',
        title: 'Title',
        type: 'string',
        validation: (Rule) => Rule.required(),
      }),
    ],
    preview: {
      select: {
        title: 'title',
        subtitle: 'identifier',
      },
    },
  });

  constructor() {
    super(CategoryDescriptor.schemaType);
  }

  build(descriptors: ContentDescriptor[]): SchemaTypeDefinition {
    return this.schema;
  }
}
