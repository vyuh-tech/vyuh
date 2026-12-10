import { defineField, defineType, SchemaTypeDefinition } from 'sanity';
import { AiOutlineAim } from 'react-icons/ai';

export const coachmarkContainerModifier: SchemaTypeDefinition = defineType({
  name: 'modifier.coachmark.container',
  title: 'Coach Mark Container',
  type: 'object',
  icon: AiOutlineAim,
  fields: [
    defineField({
      name: 'targets',
      type: 'array',
      of: [{ type: 'string' }],
      validation: (Rule) => Rule.required(),
      description: 'List of target IDs that this container will highlight. The coach marks will be shown in the order specified.',
    }),
    defineField({
      name: 'autoStart',
      type: 'boolean',
      initialValue: true,
      description: 'When enabled, the coach marks will start automatically when the page loads',
    }),
  ],
  preview: {
    select: {
      targets: 'targets',
      autoStart: 'autoStart'
    },
    prepare({ targets, autoStart }) {
      return {
        title: 'Coachmark Container',
        subtitle: `Targets: ${targets?.join(', ')} | AutoStart: ${autoStart}`
      };
    }
  }
});
