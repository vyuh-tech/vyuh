import { definePlugin } from 'sanity';
import { structureTool } from 'sanity/structure';
import { deskStructure } from './deskStructure';
import { defaultDocumentNode } from './defaultDocumentNode';
import { visionTool } from '@sanity/vision';

import {
  bootstrap,
  FeatureDescriptor,
  PluginSchemaBuilder,
} from '@vyuh/sanity-schema-core';

export interface VyuhStructureConfig {
  features: FeatureDescriptor[];
  plugins?: PluginSchemaBuilder[];
}

export const vyuh = definePlugin<VyuhStructureConfig>((config) => {
  return {
    name: 'vyuh-structure-plugin',
    title: 'Vyuh Structure Plugin',
    plugins: [
      structureTool({ structure: deskStructure, defaultDocumentNode }),
      visionTool(),
    ],
    schema: {
      types: bootstrap(config.features, config.plugins),
      templates: [
        {
          id: 'route-by-category',
          title: 'Route (with Category)',
          schemaType: 'vyuh.route',
          parameters: [{ name: 'categoryId', type: 'string' }],
          value: (params: any) => ({
            category: { _type: 'reference', _ref: params.categoryId },
          }),
        },
        {
          id: 'conditional-route-by-category',
          title: 'Conditional Route (with Category)',
          schemaType: 'vyuh.conditionalRoute',
          parameters: [{ name: 'categoryId', type: 'string' }],
          value: (params: any) => ({
            category: { _type: 'reference', _ref: params.categoryId },
          }),
        },
      ],
    },
  };
});
