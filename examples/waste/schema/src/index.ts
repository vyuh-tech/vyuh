import { FeatureDescriptor } from '@vyuh/sanity-schema-core';
import { RouteDescriptor } from '@vyuh/sanity-schema-system';

export const schema = new FeatureDescriptor({
  name: 'schema',
  title: 'Schema',
  description: 'Schema for the Schema feature',
  contents: [
    new RouteDescriptor({
      regionItems: [],
    }),
  ],
  contentSchemaBuilders: [],
});
