import { defineField, defineType, SchemaTypeDefinition } from 'sanity';
import { MdOutlineLightbulb } from 'react-icons/md';

export const coachmarkModifier: SchemaTypeDefinition = defineType({
  name: 'modifier.coachmark',
  title: 'Coach Mark',
  type: 'object',
  icon: MdOutlineLightbulb,
  fields: [
    defineField({
      name: 'title',
      type: 'string',
      validation: (Rule) => Rule.required(),
      description: 'Short heading text for the coach mark',
    }),
    defineField({
      name: 'description',
      type: 'text',
      validation: (Rule) => Rule.required(),
      description: 'Detailed explanation of the highlighted feature or element',
    }),
    defineField({
      name: 'targetKey',
      type: 'string',
      validation: (Rule) => Rule.required(),
      description: 'Unique identifier of the UI element this coach mark points to',
    }),
  ],
  preview: {
    select: {
      title: 'title',
      description: 'description',
      targetKey: 'targetKey'
    },
    prepare({ title, description, targetKey }) {
      return {
        title: `Coachmark [${targetKey ?? '---'}]`,
        subtitle: `${title} - ${description}`
      }
    }
  }
});
