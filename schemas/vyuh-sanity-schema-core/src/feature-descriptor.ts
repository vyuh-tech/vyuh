import { SchemaTypeDefinition } from 'sanity';
import {
  ContentDescriptor,
  ContentSchemaBuilder,
  ContentSchemaModifier,
} from './content-types';

type RequiredProps = 'name' | 'title';
type FeatureDescriptorProps = Partial<Omit<FeatureDescriptor, RequiredProps>> &
  Pick<FeatureDescriptor, RequiredProps>;

export abstract class PluginSchemaBuilder {
  protected constructor(public readonly pluginType: string) {}

  build(descriptors: FeatureDescriptor[]): SchemaTypeDefinition[] {
    throw new Error('Missing build method for PluginSchemaBuilder');
  }
}

export class FeatureDescriptor {
  name: string;
  title: string;
  description: string;
  contents: ContentDescriptor[];
  contentModifiers: SchemaTypeDefinition[];
  contentSchemaBuilders: ContentSchemaBuilder[];
  contentSchemaModifiers: ContentSchemaModifier[];

  actions: SchemaTypeDefinition[];
  conditions: SchemaTypeDefinition[];
  analyticsContexts: SchemaTypeDefinition[];

  constructor(props: FeatureDescriptorProps) {
    this.name = props.name;
    this.title = props.title;
    this.description = props.description ?? '';

    this.contents = props.contents ?? [];
    this.contentModifiers = props.contentModifiers ?? [];
    this.contentSchemaBuilders = props.contentSchemaBuilders ?? [];
    this.contentSchemaModifiers = props.contentSchemaModifiers ?? [];

    this.analyticsContexts = props.analyticsContexts ?? [];
    this.actions = props.actions ?? [];
    this.conditions = props.conditions ?? [];

    this.setSourceFeature();
  }

  private setSourceFeature() {
    // Set sourceFeature
    for (let item of this.contents) {
      item._sourceFeature = {
        name: this.name,
        title: this.title,
        description: this.description,
      };
    }

    for (let item of this.contentSchemaBuilders) {
      item._sourceFeature = {
        name: this.name,
        title: this.title,
        description: this.description,
      };
    }
  }
}
