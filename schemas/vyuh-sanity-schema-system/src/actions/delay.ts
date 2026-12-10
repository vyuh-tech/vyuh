import { defineField, defineType } from 'sanity';
import { TbHourglass as Icon } from 'react-icons/tb';

export const delayAction = defineType({
  name: 'vyuh.action.delay',
  type: 'object',
  title: 'Delay',
  icon: Icon,
  fields: [
    defineField({
      name: 'milliseconds',
      title: 'Milliseconds (ms)',
      type: 'number',
      validation: (Rule) => Rule.required(),
      initialValue: 0,
    }),
    defineField({
      name: 'message',
      type: 'string',
      title: 'Message',
      initialValue: '',
    }),
  ],
  preview: {
    select: {
      title: 'title',
      milliseconds: 'milliseconds',
      message: 'message',
    },
    prepare(props) {
      return {
        title: 'Delay',
        subtitle: `Ms: ${props.milliseconds ?? '0'} | Message: ${props.message ?? '---'}`,
      };
    },
  },
});
