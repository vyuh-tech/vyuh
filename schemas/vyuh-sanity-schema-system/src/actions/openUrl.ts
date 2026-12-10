import { defineField, defineType } from 'sanity';
import { FaExternalLinkAlt as Icon } from 'react-icons/fa';

export const openUrl = defineType({
  name: 'vyuh.action.openUrl',
  type: 'object',
  title: 'Open Url',
  icon: Icon,
  fields: [
    defineField({
      name: 'title',
      type: 'string',
      title: 'Title',
      initialValue: 'Open Url',
    }),
    defineField({
      name: 'url',
      type: 'url',
      title: 'Url',
      description: 'A Url can be a http(s):, mailto:, sms:, or a tel: link',
      validation: (Rule) =>
        Rule.uri({
          scheme: ['http', 'https', 'mailto', 'sms', 'tel'],
          allowRelative: false,
        }).required(),
    }),
    defineField({
      name: 'mode',
      type: 'string',
      title: 'Launch Mode',
      description: 'The launch behavior to use when invoking this url',
      initialValue: 'platformDefault',
      options: {
        list: [
          { title: 'Platform Default', value: 'platformDefault' },
          { title: 'In App', value: 'inApp' },
          { title: 'External App', value: 'externalApp' },
        ],
      },
    }),
  ],
  preview: {
    select: {
      title: 'title',
      url: 'url',
      mode: 'mode',
    },
    prepare(props) {
      return {
        title: props.title ?? 'Open Url',
        subtitle: `Url: ${props.url ?? '---'} | Mode: ${props.mode ?? '---'}`,
      };
    },
  },
});
