import { ListItemBuilder, StructureBuilder } from 'sanity/structure';
import { groupBy } from 'lodash-es';
import { FeatureMetadata } from '@vyuh/sanity-schema-core';
import { TfiPackage as FeatureIcon } from 'react-icons/tfi';

export const deskStructure = (S: StructureBuilder) =>
  S.list()
    .title('Content')
    .items(itemsGroupedByFeature(S, S.documentTypeListItems()));

function itemsGroupedByFeature(
  S: StructureBuilder,
  schemas: ListItemBuilder[],
) {
  // Extract and organize the FeatureMetadata by the feature-name
  const featureMetadata: { [key in string]: FeatureMetadata } = {};
  schemas.forEach((schema) => {
    // @ts-ignore
    const feature = schema.spec.schemaType?._sourceFeature as FeatureMetadata;
    if (feature) {
      featureMetadata[feature.name] = feature;
    }
  });

  // All doc-types grouped by feature
  const docTypeGroups = groupBy(
    schemas,
    // @ts-ignore
    (x) => x.spec.schemaType?._sourceFeature?.name ?? '__unknown__',
  );

  const sanityDocTypes = docTypeGroups['__unknown__'] ?? [];

  const systemDocTypes = docTypeGroups['system'] ?? [];

  const featureDocTypes = Object.keys(docTypeGroups)
    .filter(
      (featureName) =>
        featureName !== 'system' && featureName !== '__unknown__',
    )
    // @ts-ignore
    .sort((x) => featureMetadata[x].title)
    .map((featureName) => {
      const featureMeta = featureMetadata[featureName];

      const childItems = S.list()
        .title(featureMeta.title)
        .items(docTypeGroups[featureName]);
      return (
        S.listItem()
          // @ts-ignore
          .title(featureMeta.title)
          .id(featureMeta.name)
          .icon(FeatureIcon)
          .child(childItems)
      );
    });

  return [
    ...sanityDocTypes,
    S.divider().title('System'),
    ...systemDocTypes,
    S.divider().title('Filters'),
    routesByCategory(S),
    uncategorizedRoutes(S),
    S.divider().title('Features'),
    ...featureDocTypes,
  ];
}

function routesByCategory(S: StructureBuilder) {
  return S.listItem()
    .title('Routes by Category')
    .id('routesByCategory')
    .child(
      S.documentTypeList('vyuh.category')
        .title('Category')
        .child((categoryId) => {
          return S.documentList()
            .id('route')
            .title('Routes')
            .apiVersion('v2024-02-16')
            .filter(
              `_type in ["vyuh.route", "vyuh.conditionalRoute"] && category._ref == "${categoryId}"`,
            )
            .defaultOrdering([{ field: 'title', direction: 'asc' }])
            .initialValueTemplates([
              S.initialValueTemplateItem('route-by-category', { categoryId }),
              S.initialValueTemplateItem('conditional-route-by-category', {
                categoryId,
              }),
            ]);
        }),
    );
}

function uncategorizedRoutes(S: StructureBuilder) {
  return S.listItem()
    .title('Uncategorized Routes')
    .id('routesUncategorized')
    .child(
      S.documentList()
        .id('route')
        .title('Routes')
        .apiVersion('2024-02-16')
        .filter(
          `_type in ["vyuh.route", "vyuh.conditionalRoute"] && !defined(category._ref)`,
        )
        .defaultOrdering([{ field: '_type', direction: 'asc' }]),
    );
}
