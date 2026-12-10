import { defineField, defineType } from 'sanity';
import { MdRestartAlt as Icon } from 'react-icons/md';

export const restartAction = defineType({
  name: 'vyuh.action.restart',
  title: 'Restart Application',
  type: 'object',
  icon: Icon,
  fields: [
    defineField({
      name: 'title',
      title: 'Title',
      initialValue: 'Restart Application',
      type: 'string',
      readOnly: true,
    }),
  ],
});
