import {defineType, defineField} from 'sanity'

export default defineType({
  name: 'waste.pickup',
  title: 'Waste Pickup',
  type: 'document',
  fields: [
    defineField({
      name: 'user',
      title: 'User',
      type: 'reference',
      to: [{type: 'waste.user'}],
      validation: Rule => Rule.required()
    }),
    defineField({
      name: 'scheduledDate',
      title: 'Scheduled Date',
      type: 'datetime',
      validation: Rule => Rule.required()
    }),
    defineField({
      name: 'wasteType',
      title: 'Waste Type',
      type: 'string',
      options: {
        list: ['general', 'recyclable', 'organic', 'hazardous']
      },
      validation: Rule => Rule.required()
    }),
    defineField({
      name: 'status',
      title: 'Status',
      type: 'string',
      options: {
        list: ['scheduled', 'in-progress', 'completed', 'cancelled']
      },
      validation: Rule => Rule.required()
    }),
    defineField({
      name: 'slug',
      title: 'Slug',
      type: 'slug',
      options: {
        source: doc => `${doc.user}-${doc.scheduledDate}`,
        maxLength: 96
      },
      validation: Rule => Rule.required()
    }),
    defineField({
      name: 'notes',
      title: 'Special Instructions',
      type: 'text'
    })
  ]
})
