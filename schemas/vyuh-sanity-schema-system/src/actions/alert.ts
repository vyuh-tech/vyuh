import { defineField, defineType, SchemaTypeDefinition } from 'sanity';
import { TbAlertSquare as Icon } from 'react-icons/tb';
import { MdCallToAction as ActionIcon } from 'react-icons/md';

const userAction: SchemaTypeDefinition = defineType({
  name: 'vyuh.action.alert.userAction',
  title: 'User Action',
  type: 'object',
  icon: ActionIcon,
  fields: [
    defineField({
      name: 'title',
      type: 'string',
      title: 'Title',
      validation: (Rule) => Rule.required(),
    }),
    defineField({
      name: 'action',
      type: 'vyuh.action',
      title: 'Action',
    }),
  ],
});

export const alertAction = defineType({
  name: 'vyuh.action.alert',
  type: 'object',
  title: 'Show Alert',
  icon: Icon,
  fields: [
    defineField({
      name: 'title',
      type: 'string',
      title: 'Title',
      validation: (Rule) => Rule.required(),
    }),
    defineField({
      name: 'message',
      type: 'string',
      title: 'Message',
    }),
    defineField({
      name: 'actions',
      type: 'array',
      // @ts-ignore
      of: [userAction],
      title: 'Actions',
    }),
    defineField({
      name: 'barrierDismissible',
      type: 'boolean',
      title: 'Dismissible with outside tap/click',
      initialValue: true,
    }),
  ],
  preview: {
    select: {
      title: 'title',
      actions: 'actions',
      barrierDismissible: 'barrierDismissible',
    },
    prepare(props) {
      const actions = props.actions || [];

      return {
        title: 'Show Alert',
        subtitle: `Title: ${props.title} | Actions: ${actions.length} | Dismissible: ${props.barrierDismissible ? 'Yes' : 'No'}`,
      };
    },
  },
});
