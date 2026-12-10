import { defineField, defineType } from 'sanity';
import { RxSection as Icon } from 'react-icons/rx';

export const region = defineType({
  name: 'vyuh.region',
  title: 'Region',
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

export const regionObject = defineType({
  title: 'Region',
  name: 'region',
  type: 'object',
  icon: Icon,
  fields: [
    defineField({
      title: 'Region',
      name: 'region',
      type: 'reference',
      to: [{ type: 'vyuh.region' }],
      weak: true,
    }),
    defineField({
      name: 'items',
      title: 'Items',
      type: 'array',
      of: [],
      options: {
        insertMenu: {
          groups: [],
        },
      },
    }),
  ],
  preview: {
    select: {
      title: 'region.title',
      subtitle: 'region.identifier',
    },
  },
});
