import { defineField, defineType, SchemaTypeDefinition } from 'sanity';
import { RxBox as Icon } from 'react-icons/rx';
import { ComponentType, ReactNode } from 'react';

// @ts-ignore
export const defaultLayoutConfiguration: (
  schemaType: string,
  title?: string,
  icon?: ComponentType | ReactNode,
) => SchemaTypeDefinition = (schemaType, title, icon) =>
  defineType({
    name: schemaType,
    type: 'object',
    icon: icon ?? Icon,
    title: title ?? 'Default',
    fields: [
      defineField({
        name: 'title',
        title: 'Title',
        type: 'string',
        initialValue: title ?? 'Default Layout',
        readOnly: true,
      }),
    ],
    preview: {
      select: {
        title: 'title',
      },
      prepare({ title }) {
        return {
          title,
          subtitle: schemaType,
        };
      },
    },
  });
