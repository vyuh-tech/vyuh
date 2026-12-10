import { defineType, defineField } from 'sanity';
import { MdGroup } from 'react-icons/md';

export const team = defineType({
  name: 'wtt.team',
  title: 'Team',
  type: 'document',
  icon: MdGroup,
  fields: [
    defineField({
      name: 'name',
      type: 'string',
      description: 'Team name for display',
      validation: (Rule) => Rule.required(),
    }),
    defineField({
      name: 'player1',
      type: 'reference',
      to: [{ type: 'wtt.player' }],
      validation: (Rule) => Rule.required(),
    }),
    defineField({
      name: 'player2',
      type: 'reference',
      to: [{ type: 'wtt.player' }],
      validation: (Rule) => Rule.required(),
    }),
    defineField({
      name: 'country',
      type: 'string',
      description: 'Country represented by the team',
    }),
  ],
  preview: {
    select: {
      name: 'name',
      player1Name: 'player1.name',
      player2Name: 'player2.name',
      country: 'country',
    },
    prepare({ name, player1Name, player2Name, country }) {
      return {
        title: name || `${player1Name} / ${player2Name}`,
        subtitle: `${player1Name}, ${player2Name} | ${country}`,
      };
    },
  },
});
