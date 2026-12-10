import { defineType, defineField } from 'sanity';
import { MdSportsKabaddi } from 'react-icons/md';

export const coach = defineType({
  name: 'wtt.coach',
  title: 'Coach',
  type: 'document',
  icon: MdSportsKabaddi,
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
      name: 'biography',
      type: 'text',
      rows: 3,
    }),
    defineField({
      name: 'specialization',
      type: 'array',
      of: [{ type: 'string' }],
      options: {
        list: [
          { title: 'Technical Training', value: 'technical' },
          { title: 'Physical Conditioning', value: 'physical' },
          { title: 'Mental Training', value: 'mental' },
          { title: 'Strategy Development', value: 'strategy' },
        ],
      },
    }),
    defineField({
      name: 'achievements',
      type: 'array',
      of: [{ type: 'string' }],
    }),
    defineField({
      name: 'activePlayers',
      type: 'array',
      of: [{ type: 'reference', to: [{ type: 'wtt.player' }] }],
    }),
  ],
  preview: {
    select: {
      title: 'name',
      subtitle: 'country',
      media: 'photo',
    },
  },
});
