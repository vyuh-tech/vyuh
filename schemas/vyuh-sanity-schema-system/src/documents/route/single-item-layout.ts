import { defineField, defineType, SchemaTypeDefinition } from 'sanity';
import { menuAction } from './menu-action';

export const singleItemLayout: SchemaTypeDefinition = defineType({
  name: 'vyuh.route.layout.single',
  type: 'object',
  title: 'Single Item Layout',
  fields: [
    defineField({
      name: 'useSafeArea',
      title: 'Use Safe Area',
      type: 'boolean',
    }),
    defineField({
      name: 'showAppBar',
      title: 'Show App Bar',
      type: 'boolean',
    }),
    defineField({
      name: 'actions',
      title: 'Actions',
      type: 'array',
      // @ts-ignore
      of: [menuAction],
    }),
  ],
  preview: {
    select: {
      useSafeArea: 'useSafeArea',
      showAppBar: 'showAppBar',
      actions: 'actions',
    },
    prepare(props) {
      const actions = (props.actions ?? []).map((x: any) => x.title).join(', ');

      return {
        title: 'Single Item Layout',
        subtitle: `Safe Area: ${props.useSafeArea ? 'Yes' : 'No'} | AppBar: ${props.showAppBar ? 'Yes' : 'No'} | Actions: ${actions || '---'}`,
      };
    },
  },
});
