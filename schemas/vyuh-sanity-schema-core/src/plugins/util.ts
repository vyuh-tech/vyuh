import { FeatureDescriptor } from '../feature-descriptor';
import { ContentDescriptor } from '../content-types';

export function buildGroupsFromFeatureDescriptors(
  descriptors: FeatureDescriptor[],
  extractSchemaTypes: (d: FeatureDescriptor) => string[],
) {
  const itemGroups: { [key: string]: string[] } = {};
  descriptors.forEach((d) => {
    const key = d.title ?? '* Untitled *';
    const schemaTypes = extractSchemaTypes(d);

    itemGroups[key] = itemGroups[key] ?? [];
    itemGroups[key] = itemGroups[key].concat(schemaTypes);
  });

  return Object.keys(itemGroups)
    .filter((key) => itemGroups[key].length > 0)
    .map((key) => {
      return {
        name: key,
        of: itemGroups[key],
      };
    });
}

export function buildGroupsFromContentDescriptors(
  descriptors: ContentDescriptor[],
  extractSchemaTypes: (d: ContentDescriptor) => string[],
) {
  const itemGroups: { [key: string]: string[] } = {};
  descriptors.forEach((d) => {
    const key = d._sourceFeature?.title ?? '* Untitled *';
    const schemaTypes = extractSchemaTypes(d);

    itemGroups[key] = itemGroups[key] ?? [];
    itemGroups[key] = itemGroups[key].concat(schemaTypes);
  });

  return Object.keys(itemGroups)
    .filter((key) => itemGroups[key].length > 0)
    .map((key) => {
      return {
        name: key,
        of: itemGroups[key],
      };
    });
}
