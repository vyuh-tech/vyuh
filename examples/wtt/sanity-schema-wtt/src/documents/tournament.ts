import { defineType, defineField } from 'sanity';
import { MdEmojiEvents } from 'react-icons/md';

export const tournament = defineType({
  name: 'wtt.tournament',
  title: 'Tournament',
  type: 'document',
  icon: MdEmojiEvents,
  fields: [
    defineField({
      name: 'title',
      type: 'string',
      validation: (Rule) => Rule.required(),
    }),
    defineField({
      name: 'description',
      type: 'vyuh.portableText',
      validation: (Rule) => Rule.required(),
    }),
    defineField({
      name: 'startDate',
      type: 'date',
      validation: (Rule) => Rule.required(),
    }),
    defineField({
      name: 'endDate',
      type: 'date',
      validation: (Rule) => Rule.required(),
    }),
    defineField({
      name: 'venue',
      type: 'string',
      validation: (Rule) => Rule.required(),
    }),
    defineField({
      name: 'category',
      type: 'string',
      validation: (Rule) => Rule.required(),
    }),
    defineField({
      name: 'image',
      type: 'image',
      title: 'Tournament Image',
      options: {
        hotspot: true,
      },
      validation: (Rule) => Rule.required(),
    }),
  ],
  preview: {
    select: {
      title: 'title',
      startDate: 'startDate',
      endDate: 'endDate',
      venue: 'venue',
      category: 'category',
      media: 'image',
    },
    prepare({ title, startDate, endDate, venue, category, media }) {
      const date =
        startDate === endDate ? startDate : `${startDate} - ${endDate}`;

      return {
        title,
        subtitle: `${date} | ${venue} | ${category}`,
        media,
      };
    },
  },
});
