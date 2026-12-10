import { defineField, defineType, SchemaTypeDefinition } from 'sanity';
import { menuAction } from './menu-action';

export const defaultRouteLayout: SchemaTypeDefinition = defineType({
  name: 'vyuh.route.layout.default',
  type: 'object',
  title: 'System Default',
  fields: [
    defineField({
      name: 'showAppBar',
      title: 'Show App Bar',
      type: 'boolean',
      initialValue: true,
    }),
    defineField({
      name: 'useSafeArea',
      title: 'Use Safe Area',
      type: 'boolean',
      initialValue: true,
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
      showAppBar: 'showAppBar',
      useSafeArea: 'useSafeArea',
      actions: 'actions',
    },
    prepare(props) {
      const actions = (props.actions ?? []).map((x: any) => x.title).join(', ');
      return {
        title: 'System Default',
        subtitle: `SafeArea: ${props.useSafeArea ?? false} | AppBar: ${props.showAppBar ?? false} | Actions: ${actions.length}`,
      };
    },
  },
});
