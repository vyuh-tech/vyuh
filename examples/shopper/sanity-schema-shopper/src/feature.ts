import {
  FeatureDescriptor,
  BuiltContentSchemaBuilder,
  DefaultFieldsModifier,
} from '@vyuh/sanity-schema-core';
import { RouteDescriptor } from '@vyuh/sanity-schema-system';
import { product } from './documents/product';
import { category } from './documents/category';
import { collection } from './documents/collection';
import { brand } from './documents/brand';
import { store } from './documents/store';

export const shopper = new FeatureDescriptor({
  name: 'shopper',
  title: 'Retail Shopping',
  description:
    'A comprehensive retail shopping feature encompassing products, categories, collections, brands, and store management for a complete e-commerce solution',
  contents: [
    new RouteDescriptor({
      regionItems: [
        { type: product.name },
        { type: category.name },
        { type: collection.name },
        { type: brand.name },
        { type: store.name },
      ],
    }),
  ],
  contentSchemaBuilders: [
    new BuiltContentSchemaBuilder(product),
    new BuiltContentSchemaBuilder(category),
    new BuiltContentSchemaBuilder(collection),
    new BuiltContentSchemaBuilder(brand),
    new BuiltContentSchemaBuilder(store),
  ],
  contentSchemaModifiers: [
    new DefaultFieldsModifier({
      excludedSchemaTypes: [
        { type: product.name },
        { type: category.name },
        { type: collection.name },
        { type: brand.name },
        { type: store.name },
      ],
    }),
  ],
});
