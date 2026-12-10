import { SchemaTypeDefinition } from 'sanity';
import { FeatureDescriptor } from './feature-descriptor';

export interface FeatureMetadata {
  name: string;
  title: string;
  description: string;
}

export abstract class ContentDescriptor {
  layouts: SchemaTypeDefinition[];

  /**
   * @internal
   */
  _sourceFeature?: FeatureMetadata;

  protected constructor(
    public readonly schemaType: string,
    props: Partial<Omit<ContentDescriptor, 'schemaType'>>,
  ) {
    this.layouts = props.layouts ?? [];
  }
}

export abstract class ContentSchemaBuilder {
  /**
   * @internal
   */
  _sourceFeature?: FeatureMetadata;

  protected constructor(public readonly schemaType: string) {}

  // eslint-disable-next-line @typescript-eslint/no-unused-vars
  build(descriptors: ContentDescriptor[]): SchemaTypeDefinition {
    throw new Error('Missing build method');
  }
}

export interface ContentSchemaModifier {
  name: string;

  /**
   * / This method will be called for all ContentDescriptor instances
   * / for a specific contentType
   */
  modify(
    schema: SchemaTypeDefinition,
    descriptors: ContentDescriptor[],
    featureDescriptors: FeatureDescriptor[],
  ): SchemaTypeDefinition;

  /**
   * Merges the specified pages schema modifier into this object.
   *
   * @param {ContentSchemaModifier} contentSchemaModifier - The pages schema modifier to merge.
   * @return {void} This function does not return a value.
   */
  merge(contentSchemaModifier: ContentSchemaModifier): void;
}

export class BuiltContentSchemaBuilder extends ContentSchemaBuilder {
  schema: SchemaTypeDefinition;

  constructor(schema: SchemaTypeDefinition) {
    super(schema.name);
    this.schema = schema;
  }

  // eslint-disable-next-line @typescript-eslint/no-unused-vars
  build(descriptors: ContentDescriptor[]): SchemaTypeDefinition {
    return this.schema;
  }
}
