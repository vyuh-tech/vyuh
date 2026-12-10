import { defineField, defineType } from 'sanity';
import { BsWindow as Icon } from 'react-icons/bs';
import { linkComboFields } from '../components/link-combo-fields';

export const openInDialog = defineType({
  name: 'vyuh.action.openInDialog',
  type: 'object',
  title: 'Open in Dialog',
  icon: Icon,
  fields: [
    ...linkComboFields,
    defineField({
      name: 'behavior',
      title: 'Dialog Behavior',
      type: 'string',
      options: {
        list: [
          { value: 'modalBottomSheet', title: 'Modal Bottom Sheet' },
          { value: 'fullscreen', title: 'Full Screen' },
        ],
      },
      initialValue: 'modalBottomSheet',
    }),
  ],
  preview: {
    select: {
      linkType: 'linkType',
      behavior: 'behavior',
    },
    prepare(props) {
      return {
        title: 'Open in Dialog',
        subtitle: `${props.linkType ?? '---'} | ${props.behavior ?? '---'}`,
      };
    },
  },
});
