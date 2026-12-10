import { defineField, defineType, SchemaTypeDefinition } from 'sanity';
import { BsFile as RouteIcon } from 'react-icons/bs';
import { groupBy } from 'lodash-es';

const linkedRoute: SchemaTypeDefinition = defineType({
  type: 'object',
  title: 'Linked Route',
  icon: RouteIcon,
  // @ts-ignore
  fields: [
    defineField({
      name: 'title',
      title: 'Title',
      type: 'string',
      validation: (Rule) => Rule.required(),
    }),
    defineField({
      name: 'description',
      title: 'Description',
      type: 'string',
    }),
    defineField({
      name: 'identifier',
      title: 'Identifier',
      type: 'string',
      validation: (Rule) => Rule.required(),
    }),
    defineField({
      name: 'route',
      title: 'Route',
      type: 'reference',
      to: [{ type: 'vyuh.route' }],
      weak: true,
      validation: (Rule) => Rule.required(),
    }),
  ],
});

export const tabLayoutConfiguration: SchemaTypeDefinition = defineType({
  name: 'vyuh.route.layout.tabs',
  type: 'object',
  title: 'Tab Layout',
  fields: [
    defineField({
      name: 'routes',
      title: 'Linked Routes',
      type: 'array',
      of: [linkedRoute],
      validation: (Rule) => {
        return [
          Rule.min(2),
          Rule.custom((routes: any[] | undefined, context) => {
            const draftPrefix = 'drafts.';

            const ids = (routes ?? []).map((p: any) =>
              p.route._ref.replace(draftPrefix, ''),
            );
            const parentId = (context.document as any)._id.replace(
              draftPrefix,
              '',
            );

            const matchesParent = ids.includes(parentId);
            if (matchesParent) {
              return 'Linked Route should not link to itself';
            }

            return true;
          }),
          Rule.custom((routes: any[] | undefined, context) => {
            const ids = (routes ?? []).map((p: any) => p.identifier);

            const uniqueIds = groupBy(ids);
            const containsDuplicate =
              ids.length > 0 && ids.length > Object.keys(uniqueIds).length;
            if (containsDuplicate) {
              const duplicates = Object.keys(uniqueIds).filter(
                (key) => uniqueIds[key].length > 1,
              );
              return `Duplicate identifier(s) found in the linked routes: [${duplicates.join(
                ', ',
              )}]`;
            }

            return true;
          }),
        ];
      },
    }),
  ],
  preview: {
    select: {
      routes: 'routes',
    },
    prepare(props) {
      return {
        title: 'Tab Layout',
        subtitle: (props.routes ?? []).map((x: any) => x.title).join(', '),
      };
    },
  },
});
