import { defineField, defineType, SchemaTypeDefinition } from 'sanity';
import { BsWindow } from 'react-icons/bs';
import { IoTabletPortraitOutline } from 'react-icons/io5';

export const pageType: SchemaTypeDefinition = defineType({
  name: 'vyuh.route.page',
  title: 'Page',
  type: 'object',
  icon: IoTabletPortraitOutline,
  fields: [
    defineField({
      name: 'behavior',
      title: 'Behavior',
      type: 'string',
      initialValue: 'material',
      options: {
        list: [
          { value: 'material', title: 'Material' },
          { value: 'cupertino', title: 'Cupertino' },
        ],
      },
    }),
  ],
  preview: {
    select: {
      behavior: 'behavior',
    },
    prepare({ behavior }) {
      return {
        title: 'Page',
        subtitle: behavior,
      };
    },
  },
});

export const dialogType: SchemaTypeDefinition = defineType({
  name: 'vyuh.route.dialog',
  title: 'Dialog',
  type: 'object',
  icon: BsWindow,
  fields: [
    defineField({
      name: 'behavior',
      title: 'Behavior',
      type: 'string',
      initialValue: 'modalBottomSheet',
      options: {
        list: [
          { value: 'modalBottomSheet', title: 'Modal Bottom Sheet' },
          { value: 'fullscreen', title: 'Fullscreen' },
        ],
      },
    }),
  ],
  preview: {
    select: {
      behavior: 'behavior',
    },
    prepare({ behavior }) {
      return {
        title: 'Dialog',
        subtitle: behavior,
      };
    },
  },
});
