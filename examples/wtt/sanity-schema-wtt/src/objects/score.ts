import { defineType, defineField } from 'sanity';

export const game = defineType({
  name: 'wtt.game',
  title: 'Game',
  type: 'object',
  options: {
    columns: 2,
  },
  fields: [
    defineField({
      name: 'player1Score',
      type: 'number',
      validation: (Rule) => Rule.required().min(0),
    }),
    defineField({
      name: 'player2Score',
      type: 'number',
      validation: (Rule) => Rule.required().min(0),
    }),
    defineField({
      name: 'servingPlayer',
      title: 'Serving Player',
      type: 'string',
      options: {
        list: [
          { title: 'Player 1', value: 'player1' },
          { title: 'Player 2', value: 'player2' },
        ],
        layout: 'radio',
      },
      validation: (Rule) => Rule.required(),
    }),
  ],
  preview: {
    select: {
      player1Score: 'player1Score',
      player2Score: 'player2Score',
    },
    prepare({ player1Score, player2Score }) {
      return {
        title: `${player1Score}-${player2Score}`,
        subtitle:
          player1Score > player2Score ? 'Player 1 wins' : 'Player 2 wins',
      };
    },
  },
});

export const score = defineType({
  name: 'wtt.score',
  title: 'Score',
  type: 'object',
  fields: [
    defineField({
      name: 'games',
      type: 'array',
      of: [{ type: 'wtt.game' }],
      validation: (Rule) => Rule.required(),
    }),
    defineField({
      name: 'winner',
      type: 'reference',
      to: [{ type: 'wtt.player' }, { type: 'wtt.team' }],
    }),
  ],
  preview: {
    select: {
      games: 'games',
      winner: 'winner',
    },
    prepare({ games = [], winner }) {
      const gamesWonByPlayer1 = games.filter(
        (game) => game.player1Score > game.player2Score,
      ).length;
      const gamesWonByPlayer2 = games.filter(
        (game) => game.player2Score > game.player1Score,
      ).length;

      const gameScores = games
        .map((game) => `${game.player1Score}-${game.player2Score}`)
        .join(', ');

      return {
        title: `${gamesWonByPlayer1}-${gamesWonByPlayer2}`,
        subtitle: gameScores ? `(${gameScores})` : 'No games played',
      };
    },
  },
});
