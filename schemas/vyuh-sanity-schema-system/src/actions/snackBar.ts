import { defineField, defineType } from 'sanity';
import { CgToolbarTop as Icon } from 'react-icons/cg';

export const showSnackBar = defineType({
  name: 'vyuh.action.snackbar.show',
  type: 'object',
  title: 'Show Snack Bar',
  icon: Icon,
  fields: [
    defineField({
      name: 'title',
      type: 'string',
      title: 'Title',
    }),
    defineField({
      name: 'showForSeconds',
      type: 'number',
      title: 'Duration to show (in seconds)',
      initialValue: 3,
    }),
    defineField({
      name: 'allowClosing',
      type: 'boolean',
      title: 'Allow Closing',
      initialValue: false,
    }),
    defineField({
      name: 'behavior',
      type: 'string',
      title: 'Behavior',
      initialValue: 'fixed',
      options: {
        list: [
          { title: 'Fixed', value: 'fixed' },
          { title: 'Floating', value: 'floating' },
        ],
      },
    }),
  ],
  preview: {
    select: {
      title: 'title',
      allowClosing: 'allowClosing',
      behavior: 'behavior',
      showForSeconds: 'showForSeconds',
    },
    prepare(props) {
      return {
        title: props.title ?? 'Show Snack Bar',
        subtitle: `${props.allowClosing ? 'Allow Closing' : 'No Closing'} | ${props.behavior} | ${props.showForSeconds}s`,
      };
    },
  },
});

export const hideSnackBar = defineType({
  name: 'vyuh.action.snackbar.hide',
  type: 'object',
  title: 'Hide Snack Bar',
  icon: Icon,
  fields: [
    defineField({
      name: 'title',
      type: 'string',
      title: 'Title',
      initialValue: 'Hide Snack Bar',
    }),
    defineField({
      name: 'immediately',
      type: 'boolean',
      title: 'Hide Immediately',
      initialValue: false,
    }),
  ],
  preview: {
    select: {
      title: 'title',
      immediately: 'immediately',
    },
    prepare(props) {
      return {
        title: props.title ?? 'Show Snack Bar',
        subtitle: `${props.immediately ? 'Hide Immediately' : 'Hide with Animation'}`,
      };
    },
  },
});
