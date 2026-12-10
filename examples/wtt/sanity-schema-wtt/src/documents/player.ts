import { defineType, defineField } from 'sanity';
import { MdPersonSearch } from 'react-icons/md';

export const player = defineType({
  name: 'wtt.player',
  title: 'Player',
  type: 'document',
  icon: MdPersonSearch,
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
      name: 'country',
      type: 'string',
      validation: (Rule) => Rule.required(),
    }),
    defineField({
      name: 'photo',
      type: 'image',
      options: {
        hotspot: true,
      },
    }),
    defineField({
      name: 'ranking',
      type: 'number',
    }),
    defineField({
      name: 'dateOfBirth',
      type: 'date',
    }),
    defineField({
      name: 'gender',
      type: 'string',
      options: {
        list: [
          { title: 'Male', value: 'male' },
          { title: 'Female', value: 'female' },
          { title: 'Other', value: 'other' },
        ],
      },
      validation: (Rule) => Rule.required(),
    }),
    defineField({
      name: 'playingStyle',
      type: 'string',
      options: {
        list: [
          { title: 'Offensive', value: 'offensive' },
          { title: 'Defensive', value: 'defensive' },
          { title: 'All-Round', value: 'all-round' },
        ],
      },
    }),
    defineField({
      name: 'handedness',
      type: 'string',
      options: {
        list: [
          { title: 'Right-Handed', value: 'right' },
          { title: 'Left-Handed', value: 'left' },
        ],
      },
    }),
    defineField({
      name: 'biography',
      type: 'text',
      rows: 3,
    }),
    defineField({
      name: 'equipment',
      type: 'object',
      fields: [
        defineField({
          name: 'blade',
          type: 'string',
        }),
        defineField({
          name: 'forehandRubber',
          type: 'string',
        }),
        defineField({
          name: 'backhandRubber',
          type: 'string',
        }),
      ],
    }),
    defineField({
      name: 'achievements',
      type: 'array',
      of: [{ type: 'string' }],
    }),
    defineField({
      name: 'coach',
      type: 'reference',
      to: [{ type: 'wtt.coach' }],
      weak: true,
    }),
    defineField({
      name: 'socialMedia',
      type: 'object',
      fields: [
        defineField({
          name: 'instagram',
          type: 'url',
        }),
        defineField({
          name: 'twitter',
          type: 'url',
        }),
        defineField({
          name: 'facebook',
          type: 'url',
        }),
      ],
    }),
  ],
  preview: {
    select: {
      name: 'name',
      country: 'country',
      ranking: 'ranking',
      photo: 'photo',
    },
    prepare({ name, country, ranking, photo }) {
      return {
        title: name,
        subtitle: `${country}${ranking ? ` - Rank: ${ranking}` : ''}`,
        media: photo,
      };
    },
  },
});
