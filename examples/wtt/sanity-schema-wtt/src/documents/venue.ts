import { defineField, defineType } from 'sanity';

export default defineType({
  name: 'wtt.venue',
  title: 'Venue',
  type: 'document',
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
      name: 'image',
      type: 'image',
      options: { hotspot: true },
    }),
    defineField({
      name: 'description',
      type: 'vyuh.portableText',
    }),
    defineField({
      name: 'location',
      type: 'object',
      fields: [
        defineField({
          name: 'address',
          type: 'string',
          validation: (Rule) => Rule.required(),
        }),
        defineField({
          name: 'city',
          type: 'string',
          validation: (Rule) => Rule.required(),
        }),
        defineField({
          name: 'state',
          type: 'string',
        }),
        defineField({
          name: 'country',
          type: 'string',
          validation: (Rule) => Rule.required(),
        }),
        defineField({
          name: 'coordinates',
          type: 'geopoint',
        }),
      ],
    }),
    defineField({
      name: 'facilities',
      type: 'array',
      of: [
        {
          type: 'object',
          fields: [
            defineField({
              name: 'name',
              type: 'string',
              validation: (Rule) => Rule.required(),
            }),
            defineField({
              name: 'type',
              type: 'string',
              options: {
                list: [
                  { title: 'Main Arena', value: 'main_arena' },
                  { title: 'Practice Hall', value: 'practice_hall' },
                  { title: 'Media Center', value: 'media_center' },
                  { title: 'VIP Lounge', value: 'vip_lounge' },
                  { title: 'Restaurant', value: 'restaurant' },
                  { title: 'Parking', value: 'parking' },
                ],
              },
              validation: (Rule) => Rule.required(),
            }),
            defineField({
              name: 'capacity',
              type: 'number',
            }),
            defineField({
              name: 'features',
              type: 'array',
              of: [{ type: 'string' }],
            }),
          ],
        },
      ],
    }),
    defineField({
      name: 'accessibility',
      type: 'array',
      of: [
        {
          type: 'object',
          fields: [
            defineField({
              name: 'type',
              type: 'string',
              options: {
                list: [
                  { title: 'Public Transport', value: 'public_transport' },
                  { title: 'Parking', value: 'parking' },
                  { title: 'Airport', value: 'airport' },
                ],
              },
              validation: (Rule) => Rule.required(),
            }),
            defineField({
              name: 'description',
              type: 'text',
              validation: (Rule) => Rule.required(),
            }),
          ],
        },
      ],
    }),
  ],
  preview: {
    select: {
      title: 'name',
      subtitle: 'location.city',
      media: 'image',
    },
  },
});
