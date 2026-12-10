import { FieldGroup } from 'sanity';
import { capitalize } from 'lodash-es';

export enum DefaultFieldGroupName {
  main = 'main',
  configuration = 'configuration',
}

export const defaultFieldGroups: FieldGroup[] = [
  DefaultFieldGroupName.main,
  DefaultFieldGroupName.configuration,
].map((x) => ({
  name: x,
  title: capitalize(x),
}));

export interface SchemaItem {
  type: string;
  title?: string;
}
