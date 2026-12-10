import {defineType, defineField} from 'sanity'

export default defineType({
  name: 'waste.issue',
  title: 'Issue Report',
  type: 'document',
  fields: [
    defineField({
      name: 'user',
      title: 'Reported By',
      type: 'reference',
      to: [{type: 'waste.user'}],
      validation: Rule => Rule.required()
    }),
    defineField({
      name: 'bin',
      title: 'Related Bin',
      type: 'reference',
      to: [{type: 'waste.bin'}],
      weak: true
    }),
    defineField({
      name: 'issueType',
      title: 'Issue Type',
      type: 'string',
      options: {
        list: ['overflow', 'damage', 'missed_collection', 'other']
      },
      validation: Rule => Rule.required()
    }),
    defineField({
      name: 'description',
      title: 'Description',
      type: 'text',
      validation: Rule => Rule.required()
    }),
    defineField({
      name: 'status',
      title: 'Status',
      type: 'string',
      options: {
        list: ['reported', 'in_progress', 'resolved', 'closed']
      },
      validation: Rule => Rule.required()
    }),
    defineField({
      name: 'photos',
      title: 'Photos',
      type: 'array',
      of: [{type: 'image'}]
    }),
    defineField({
      name: 'location',
      title: 'Issue Location',
      type: 'geopoint',
      validation: Rule => Rule.required()
    }),
    defineField({
      name: 'slug',
      title: 'Slug',
      type: 'slug',
      options: {
        source: doc => `${doc.user}-${doc.issueType}-${doc._createdAt}`,
        maxLength: 96
      },
      validation: Rule => Rule.required()
    })
  ]
})
