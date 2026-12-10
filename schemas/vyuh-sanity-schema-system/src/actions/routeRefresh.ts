import { defineField, defineType } from 'sanity';
import { IoIosRefresh as Icon } from 'react-icons/io';

export const routeRefresh = defineType({
  name: 'vyuh.action.routeRefresh',
  type: 'object',
  title: 'Route Refresh',
  icon: Icon,
  fields: [
    defineField({
      name: 'title',
      type: 'string',
      title: 'Title',
      initialValue: 'Route Refresh',
      readOnly: true,
    }),
  ],
  preview: {
    select: {
      title: 'title',
    },
    prepare(props) {
      return {
        title: 'Route Refresh',
      };
    },
  },
});
