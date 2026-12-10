import { defineType } from 'sanity';
import { FaPalette as Icon } from 'react-icons/fa6';

export const themeModifier = defineType({
  name: 'vyuh.content.modifier.theme',
  type: 'object',
  title: 'Theme',
  icon: Icon,
  fields: [
    {
      name: 'mode',
      title: 'Mode',
      type: 'string',
      initialValue: 'light',
      options: {
        list: [
          { title: 'Light', value: 'light' },
          { title: 'Dark', value: 'dark' },
          { title: 'System', value: 'system' },
        ],
      },
    },
  ],
  preview: {
    select: {
      mode: 'mode',
    },
    prepare(selection: any) {
      return {
        title: 'Theme',
        subtitle: `Mode: ${selection.mode ?? 'light'}`,
      };
    },
  },
});
