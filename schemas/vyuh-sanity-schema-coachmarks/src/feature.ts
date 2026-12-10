import { FeatureDescriptor } from '@vyuh/sanity-schema-core';
import { coachmarkContainerModifier } from './content-modifiers/coachmark-container';
import { coachmarkModifier } from './content-modifiers/coachmark';

export const coachmarks = new FeatureDescriptor({
  name: 'coachmarks',
  title: 'Coach Marks',
  description: 'Schema for the Coach Marks feature',
  contentModifiers: [coachmarkModifier, coachmarkContainerModifier],
});
