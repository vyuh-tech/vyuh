import { defineType, defineField } from 'sanity';
import { MdSportsScore } from 'react-icons/md';
import { MatchType, MatchStatus } from '../enums';
import { capitalize } from 'lodash-es';

export const match = defineType({
  name: 'wtt.match',
  title: 'Match',
  type: 'document',
  icon: MdSportsScore,
  fields: [
    defineField({
      name: 'tournament',
      type: 'reference',
      to: [{ type: 'wtt.tournament' }],
      validation: (Rule) => Rule.required(),
    }),
    defineField({
      name: 'date',
      type: 'date',
      title: 'Match Date',
      validation: (Rule) => Rule.required(),
    }),
    defineField({
      name: 'matchType',
      type: 'string',
      options: {
        list: Object.values(MatchType).map((value) => ({
          title: capitalize(value),
          value,
        })),
      },
      validation: (Rule) => Rule.required(),
    }),
    defineField({
      name: 'round',
      type: 'string',
      validation: (Rule) => Rule.required(),
    }),
    // For singles matches
    defineField({
      name: 'player1',
      type: 'reference',
      to: [{ type: 'wtt.player' }],
      hidden: ({ document }) => document?.matchType === MatchType.doubles,
    }),
    defineField({
      name: 'player2',
      type: 'reference',
      to: [{ type: 'wtt.player' }],
      hidden: ({ document }) => document?.matchType === MatchType.doubles,
    }),
    // For doubles matches
    defineField({
      name: 'team1',
      type: 'reference',
      to: [{ type: 'wtt.team' }],
      hidden: ({ document }) => document?.matchType === MatchType.singles,
    }),
    defineField({
      name: 'team2',
      type: 'reference',
      to: [{ type: 'wtt.team' }],
      hidden: ({ document }) => document?.matchType === MatchType.singles,
    }),
    defineField({
      name: 'score',
      type: 'wtt.score',
    }),
    defineField({
      name: 'status',
      type: 'string',
      options: {
        list: Object.values(MatchStatus).map((value) => ({
          title: capitalize(value),
          value,
        })),
      },
      validation: (Rule) => Rule.required(),
    }),
  ],
  preview: {
    select: {
      matchType: 'matchType',
      player1Name: 'player1.name',
      player2Name: 'player2.name',
      team1Player1: 'team1.player1.name',
      team1Player2: 'team1.player2.name',
      team2Player1: 'team2.player1.name',
      team2Player2: 'team2.player2.name',
      round: 'round',
      tournamentTitle: 'tournament.title',
      date: 'date',
    },
    prepare({
      matchType,
      player1Name,
      player2Name,
      team1Player1,
      team1Player2,
      team2Player1,
      team2Player2,
      round,
      tournamentTitle,
      date,
    }) {
      const isSingles = matchType === MatchType.singles;
      const title = isSingles
        ? `${player1Name || '---'} vs ${player2Name || '---'}`
        : `${team1Player1} / ${team1Player2} vs ${team2Player1} / ${team2Player2}`;

      return {
        title,
        subtitle: `${round} - ${tournamentTitle} (${date})`,
      };
    },
  },
});
