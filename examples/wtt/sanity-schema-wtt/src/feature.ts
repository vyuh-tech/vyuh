import {
  FeatureDescriptor,
  BuiltContentSchemaBuilder,
  DefaultFieldsModifier,
} from '@vyuh/sanity-schema-core';
import { RouteDescriptor } from '@vyuh/sanity-schema-system';
import { tournament } from './documents/tournament';
import { player } from './documents/player';
import { match } from './documents/match';
import { team } from './documents/team.ts';
import { score, game } from './objects/score';
import { coach } from './documents/coach';
import { umpire } from './documents/umpire';
import { venue } from './documents/venue';

export const wtt = new FeatureDescriptor({
  name: 'wtt',
  title: 'Table Tennis',
  description:
    'A comprehensive table tennis feature covering tournaments, players, matches, and scoring for professional table tennis events',
  contents: [
    new RouteDescriptor({
      regionItems: [
        { type: tournament.name },
        { type: player.name },
        { type: match.name },
      ],
    }),
  ],
  contentSchemaBuilders: [
    // Documents
    new BuiltContentSchemaBuilder(tournament),
    new BuiltContentSchemaBuilder(player),
    new BuiltContentSchemaBuilder(match),
    new BuiltContentSchemaBuilder(coach),
    new BuiltContentSchemaBuilder(umpire),
    // new BuiltContentSchemaBuilder(venue),

    // Objects
    new BuiltContentSchemaBuilder(team),
    new BuiltContentSchemaBuilder(score),
    new BuiltContentSchemaBuilder(game),
  ],
  contentSchemaModifiers: [
    new DefaultFieldsModifier({
      excludedSchemaTypes: [
        { type: tournament.name },
        { type: player.name },
        { type: match.name },
        { type: team.name },
        { type: score.name },
        { type: coach.name },
        { type: umpire.name },
        // { type: venue.name },
        { type: game.name },
      ],
    }),
  ],
});
