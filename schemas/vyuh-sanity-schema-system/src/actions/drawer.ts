import { defineField, defineType } from 'sanity';
import { ImDrawer as Icon } from 'react-icons/im';

export const drawerAction = defineType({
  name: 'vyuh.action.drawer',
  type: 'object',
  title: 'Open / Close Drawer',
  icon: Icon,
  fields: [
    defineField({
      name: 'title',
      type: 'string',
      title: 'Title',
      initialValue: 'Drawer',
    }),
    defineField({
      name: 'isEndDrawer',
      type: 'boolean',
      title: 'Is End Drawer',
      initialValue: false,
    }),
    defineField({
      name: 'actionType',
      title: 'Drawer Action Type',
      type: 'string',
      options: {
        list: [
          { value: 'open', title: 'Open Drawer' },
          { value: 'close', title: 'Close Drawer' },
        ],
      },
      initialValue: 'open',
    }),
  ],
  preview: {
    select: {
      title: 'title',
      isEndDrawer: 'isEndDrawer',
      actionType: 'actionType',
    },
    prepare(props) {
      return {
        title: props.title ?? 'Drawer',
        subtitle: `${props.actionType} | ${props.isEndDrawer ? 'End Drawer' : 'Drawer'}`,
      };
    },
  },
});
