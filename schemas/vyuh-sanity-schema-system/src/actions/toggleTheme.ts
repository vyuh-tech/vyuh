import { defineField, defineType } from 'sanity';
import { CgDarkMode as Icon } from 'react-icons/cg';

export const toggleThemeAction = defineType({
  name: 'vyuh.action.toggleTheme',
  title: 'Toggle Light/Dark Theme',
  type: 'object',
  icon: Icon,
  fields: [
    defineField({
      name: 'title',
      title: 'Title',
      initialValue: 'Toggle between light and dark theme',
      type: 'string',
      readOnly: true,
    }),
  ],
});
