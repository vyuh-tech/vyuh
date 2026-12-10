import {defineType, defineField} from 'sanity'

export default defineType({
  name: 'waste.analytics',
  title: 'Waste Analytics',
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
      name: 'period',
      title: 'Time Period',
      type: 'object',
      fields: [
        {name: 'start', title: 'Start Date', type: 'date'},
        {name: 'end', title: 'End Date', type: 'date'}
      ],
      validation: Rule => Rule.required()
    }),
    defineField({
      name: 'wasteMetrics',
      title: 'Waste Metrics',
      type: 'object',
      fields: [
        {name: 'general', title: 'General Waste (kg)', type: 'number'},
        {name: 'recyclable', title: 'Recyclable Waste (kg)', type: 'number'},
        {name: 'organic', title: 'Organic Waste (kg)', type: 'number'},
        {name: 'hazardous', title: 'Hazardous Waste (kg)', type: 'number'}
      ]
    }),
    defineField({
      name: 'recyclingRate',
      title: 'Recycling Rate (%)',
      type: 'number',
      validation: Rule => Rule.min(0).max(100)
    }),
    defineField({
      name: 'carbonFootprint',
      title: 'Carbon Footprint (kg CO2)',
      type: 'number',
      validation: Rule => Rule.min(0)
    }),
    defineField({
      name: 'slug',
      title: 'Slug',
      type: 'slug',
      options: {
        source: doc => `${doc.user}-${doc.period.start}-${doc.period.end}`,
        maxLength: 96
      },
      validation: Rule => Rule.required()
    })
  ]
})
