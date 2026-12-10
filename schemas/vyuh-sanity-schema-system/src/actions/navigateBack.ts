import { defineField, defineType } from 'sanity';
import { IoMdArrowBack as Icon } from 'react-icons/io';

export const navigateBack = defineType({
  name: 'vyuh.action.navigation.back',
  type: 'object',
  title: 'Navigate Back',
  icon: Icon,
  fields: [
    defineField({
      name: 'title',
      type: 'string',
      title: 'Title',
      initialValue: 'Navigate Back',
      readOnly: true,
    }),
  ],
  preview: {
    select: {
      title: 'title',
    },
    prepare(props) {
      return {
        title: 'Navigate Back',
      };
    },
  },
});
