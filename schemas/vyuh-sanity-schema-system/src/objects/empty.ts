import { defineField, defineType } from 'sanity';
import { RxValueNone as Icon } from 'react-icons/rx';

export const empty = defineType({
  name: 'vyuh.empty',
  title: 'Empty',
  type: 'object',
  icon: Icon,
  fields: [
    defineField({
      name: 'title',
      title: 'Title',
      type: 'string',
    }),
  ],
  preview: {
    select: {
      title: 'title',
    },
    prepare({ title }) {
      return {
        title: 'Empty',
        subtitle: title,
      };
    },
  },
});
