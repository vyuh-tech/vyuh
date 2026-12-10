import { defineField, defineType } from 'sanity';
import { IoMdArrowForward as Icon } from 'react-icons/io';
import { linkComboFields } from '../components/link-combo-fields';

export const navigation = defineType({
  name: 'vyuh.action.navigation',
  type: 'object',
  title: 'Navigation',
  icon: Icon,
  fields: [
    defineField({
      name: 'title',
      type: 'string',
      title: 'Title',
    }),
    ...linkComboFields,
    defineField({
      name: 'navigationType',
      type: 'string',
      options: {
        list: [
          { value: 'go', title: 'Go' },
          { value: 'push', title: 'Push' },
          { value: 'replace', title: 'Replace' },
        ],
      },
      initialValue: 'push',
    }),
  ],
  preview: {
    select: {
      linkType: 'linkType',
      navigationType: 'navigationType',
      route: 'route.path',
      url: 'url',
    },
    prepare(props) {
      const path = props.route ?? props.url ?? '---';
      return {
        title: 'Navigation',
        subtitle: `${props.linkType} | ${props.navigationType ?? 'push'} | Path: ${path}`,
      };
    },
  },
});
