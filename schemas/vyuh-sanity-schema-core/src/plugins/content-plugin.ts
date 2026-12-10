import { FeatureDescriptor, PluginSchemaBuilder } from '../feature-descriptor';
import { SchemaTypeDefinition } from 'sanity';
import { flatMap, groupBy, isEmpty, keys, some } from 'lodash-es';
import { ContentSchemaModifier } from '../content-types';
import { copySchema } from './copy-schema';

export class ContentPluginSchemaBuilder extends PluginSchemaBuilder {
  constructor() {
    super('content');
  }

  build(features: FeatureDescriptor[]): SchemaTypeDefinition[] {
    const contents = flatMap(features, (f) => f.contents);
    const contentsByType = groupBy(contents, (c) => c.schemaType);

    const schemaBuilders = flatMap(features, (f) => f.contentSchemaBuilders);
    const buildersByType = groupBy(schemaBuilders, (s) => s.schemaType);

    if (some(keys(buildersByType), (type) => isEmpty(type))) {
      throw new Error(`Missing "schemaType" for some SchemaBuilders`);
    }

    const duplicateBuilders = keys(buildersByType).filter(
      (x) => buildersByType[x].length > 1,
    );
    if (duplicateBuilders.length > 0) {
      throw new Error(
        `Duplicate SchemaBuilders for schemaTypes: ${duplicateBuilders.join(
          ', ',
        )}`,
      );
    }

    let modifiers = this.mergeModifiers(features);

    return schemaBuilders.map((builder) => {
      const descriptors = contentsByType[builder.schemaType] ?? [];

      let schema = copySchema(builder.build(descriptors));

      for (let modifier of modifiers) {
        schema = modifier.modify(schema, descriptors, features);
      }

      // Internal property to track the source feature
      // @ts-ignore
      schema._sourceFeature = builder._sourceFeature;
      return schema;
    });
  }

  private mergeModifiers(features: FeatureDescriptor[]) {
    const modifiers = flatMap(features, (f) => f.contentSchemaModifiers);
    const groupedModifiers = groupBy(modifiers, (m) => m.name);

    const uniqueModifiers: ContentSchemaModifier[] = [];

    Object.keys(groupedModifiers).forEach((modifierName) => {
      const modifiers = groupedModifiers[modifierName];
      if (modifiers.length < 2) {
        uniqueModifiers.push(modifiers[0]);
        return;
      }

      const modifier = modifiers[0];
      for (let i = 1; i < modifiers.length; i++) {
        modifier.merge(modifiers[i]);
      }

      uniqueModifiers.push(modifier);
    });

    return uniqueModifiers;
  }
}
