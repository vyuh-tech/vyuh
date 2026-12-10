import { defineType, defineField } from 'sanity';
import { MdGavel } from 'react-icons/md';

export const umpire = defineType({
  name: 'wtt.umpire',
  title: 'Umpire',
  type: 'document',
  icon: MdGavel,
  fields: [
    defineField({
      name: 'name',
      type: 'string',
      validation: (Rule) => Rule.required(),
    }),
    defineField({
      name: 'slug',
      type: 'slug',
      options: { source: 'name' },
      validation: (Rule) => Rule.required(),
    }),
    defineField({
      name: 'photo',
      type: 'image',
      options: { hotspot: true },
    }),
    defineField({
      name: 'country',
      type: 'string',
      validation: (Rule) => Rule.required(),
    }),
    defineField({
      name: 'certification',
      type: 'string',
      options: {
        list: [
          { title: 'International Umpire', value: 'international' },
          { title: 'National Umpire', value: 'national' },
          { title: 'State Umpire', value: 'state' },
        ],
      },
      validation: (Rule) => Rule.required(),
    }),
    defineField({
      name: 'experience',
      type: 'number',
      description: 'Years of experience',
      validation: (Rule) => Rule.min(0).max(50),
    }),
    defineField({
      name: 'languages',
      type: 'array',
      of: [{ type: 'string' }],
    }),
  ],
  preview: {
    select: {
      title: 'name',
      subtitle: 'certification',
      media: 'photo',
    },
  },
});
