import {defineType, defineField} from 'sanity'

export default defineType({
  name: 'waste.bin',
  title: 'Waste Bin',
  type: 'document',
  fields: [
    defineField({
      name: 'binId',
      title: 'Bin ID',
      type: 'string',
      validation: Rule => Rule.required()
    }),
    defineField({
      name: 'location',
      title: 'Location',
      type: 'geopoint',
      validation: Rule => Rule.required()
    }),
    defineField({
      name: 'binType',
      title: 'Bin Type',
      type: 'string',
      options: {
        list: ['general', 'recyclable', 'organic', 'hazardous']
      },
      validation: Rule => Rule.required()
    }),
    defineField({
      name: 'capacity',
      title: 'Capacity (Liters)',
      type: 'number',
      validation: Rule => Rule.required().min(0)
    }),
    defineField({
      name: 'currentFillLevel',
      title: 'Current Fill Level (%)',
      type: 'number',
      validation: Rule => Rule.required().min(0).max(100)
    }),
    defineField({
      name: 'slug',
      title: 'Slug',
      type: 'slug',
      options: {
        source: 'binId',
        maxLength: 96
      },
      validation: Rule => Rule.required()
    }),
    defineField({
      name: 'lastEmptied',
      title: 'Last Emptied',
      type: 'datetime'
    })
  ]
})
