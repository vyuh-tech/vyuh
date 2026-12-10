import { defineField, defineType } from 'sanity';
import { BsFileCode as Icon } from 'react-icons/bs';

export const formAction = defineType({
  name: 'vyuh.action.form',
  type: 'object',
  title: 'Form Action',
  icon: Icon,
  fields: [
    defineField({
      name: 'actionType',
      type: 'string',
      title: 'Action Type',
      options: {
        list: [
          { value: 'validate', title: 'Validate' },
          { value: 'reset', title: 'Reset' },
        ],
      },
      validation: (Rule) => Rule.required(),
    }),
  ],
  preview: {
    select: {
      actionType: 'actionType',
    },
    prepare(props) {
      return {
        title: 'Form Action',
        subtitle: `Type: ${props.actionType ?? '---'}`,
      };
    },
  },
});
