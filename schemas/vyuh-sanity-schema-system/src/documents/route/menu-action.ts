import { defineField, defineType, SchemaTypeDefinition } from 'sanity';

export const menuAction: SchemaTypeDefinition = defineType({
  type: 'object',
  name: 'vyuh.route.menu.action',
  title: 'Menu Action',
  fields: [
    defineField({
      name: 'title',
      title: 'Title',
      type: 'string',
    }),
    defineField({
      name: 'icon',
      title: 'Icon',
      type: 'string',
      options: {
        list: [
          { value: 'home', title: 'Home' },
          { value: 'category', title: 'Category' },
          { value: 'settings', title: 'Settings' },
          { value: 'account', title: 'Account' },
          { value: 'menu', title: 'Menu' },
        ],
      },
    }),
    defineField({
      name: 'action',
      type: 'vyuh.action',
      title: 'Action',
    }),
  ],
  preview: {
    select: {
      title: 'title',
      icon: 'icon',
    },
    prepare(props) {
      return {
        title: `Menu Action (${props.title ?? '---'})`,
        subtitle: props.icon,
      };
    },
  },
});
