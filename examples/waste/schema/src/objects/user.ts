import {defineType, defineField} from 'sanity'

export default defineType({
  name: 'waste.user',
  title: 'User Profile',
  type: 'document',
  fields: [
    defineField({
      name: 'name',
      title: 'Full Name',
      type: 'string',
      validation: Rule => Rule.required()
    }),
    defineField({
      name: 'email',
      title: 'Email',
      type: 'string',
      validation: Rule => Rule.required().email()
    }),
    defineField({
      name: 'address',
      title: 'Address',
      type: 'string',
      validation: Rule => Rule.required()
    }),
    defineField({
      name: 'slug',
      title: 'Slug',
      type: 'slug',
      options: {
        source: 'name',
        maxLength: 96
      },
      validation: Rule => Rule.required()
    }),
    defineField({
      name: 'notificationPreferences',
      title: 'Notification Preferences',
      type: 'object',
      fields: [
        {name: 'email', title: 'Email Notifications', type: 'boolean'},
        {name: 'push', title: 'Push Notifications', type: 'boolean'},
        {name: 'sms', title: 'SMS Notifications', type: 'boolean'}
      ]
    })
  ]
})
