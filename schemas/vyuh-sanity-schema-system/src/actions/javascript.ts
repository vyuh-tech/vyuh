import { defineField, defineType } from 'sanity';
import { BsFileCode as Icon } from 'react-icons/bs';

export const javascript = defineType({
  name: 'vyuh.action.javascript',
  type: 'object',
  title: 'JavaScript Action',
  icon: Icon,
  fields: [
    defineField({
      name: 'script',
      type: 'text',
      title: 'Script',
      validation: (Rule) => Rule.required(),
    }),
    defineField({
      name: 'isAsync',
      type: 'boolean',
      title: 'Async',
      initialValue: false,
    }),
  ],
  preview: {
    prepare(props) {
      return {
        title: '<JavaScript>',
      };
    },
  },
});
