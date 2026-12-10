import { defineField, defineType } from 'sanity';
import { DocumentListDescriptor } from './document-list-view';
import { HiViewList as Icon } from 'react-icons/hi';

export const defaultListLayout = defineType({
  name: `${DocumentListDescriptor.schemaType}.layout.default`,
  title: 'Default Document List Layout',
  type: 'object',
  icon: Icon,
  fields: [
    defineField({
      name: 'mode',
      title: 'List View Mode',
      type: 'string',
      initialValue: 'list',
      options: {
        list: [
          { title: 'List', value: 'list' },
          { title: 'Grid', value: 'grid' },
        ],
      },
    }),
    defineField({
      name: 'aspectRatio',
      title: 'Aspect Ratio',
      type: 'number',
      initialValue: 1.0,
      options: {
        list: [
          { title: '1:2', value: 0.5 },
          { title: '2:3', value: 0.67 },
          { title: '3:4', value: 0.75 },
          { title: '1:1', value: 1 },
          { title: '3:2', value: 1.5 },
          { title: '4:3', value: 1.33 },
          { title: '2:1', value: 2 },
        ],
      },
    }),
    defineField({
      name: 'columns',
      title: 'Columns',
      type: 'number',
      initialValue: 2,
      options: {
        list: [
          { title: '2 Columns', value: 2 },
          { title: '3 Columns', value: 3 },
          { title: '4 Columns', value: 4 },
        ],
      },
      hidden: ({ parent }) => parent?.mode !== 'grid',
    }),
  ],
  preview: {
    select: {
      mode: 'mode',
      aspectRatio: 'aspectRatio',
      columns: 'columns',
    },
    prepare(selection) {
      return {
        title: 'Default Document List Layout',
        subtitle: [
          `Mode: ${selection.mode ?? 'list'}`,
          selection.mode === 'grid'
            ? `Columns: ${selection.columns ?? '---'}`
            : '',
          `Aspect Ratio: ${selection.aspectRatio ?? '1.0'}`,
        ]
          .filter((x) => x !== '')
          .join(' | '),
      };
    },
  },
});
