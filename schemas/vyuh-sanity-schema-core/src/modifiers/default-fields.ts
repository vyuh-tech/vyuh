import { FeatureDescriptor } from '../feature-descriptor';
import {
  defineField,
  FieldDefinition,
  FieldGroup,
  SchemaTypeDefinition,
} from 'sanity';
import { flatMap, uniqBy } from 'lodash-es';
import { ContentDescriptor, ContentSchemaModifier } from '../content-types';
import { SchemaItem } from '../types';
import {
  buildGroupsFromContentDescriptors,
  buildGroupsFromFeatureDescriptors,
} from '../plugins/util';

export const layoutField = () =>
  defineField({
    name: 'layout',
    title: 'Layout',
    type: 'array',
    of: [],
    validation: (Rule) => Rule.length(1),
    group: 'configuration',
    options: {
      insertMenu: {
        groups: [],
      },
    },
  });

const modifiersField = () =>
  defineField({
    name: 'modifiers',
    title: 'Modifiers',
    description:
      'Modifiers to apply to the content. The order of the modifiers is important.',
    type: 'array',
    of: [],
    group: 'configuration',
    options: {
      insertMenu: {
        groups: [],
      },
    },
  });
let builtModifierField: FieldDefinition | null = null;

export const analyticsField = () =>
  defineField({
    name: 'analytics',
    title: 'Analytics',
    type: 'vyuh.analytics',
    group: 'configuration',
  });

export class DefaultFieldsModifier implements ContentSchemaModifier {
  readonly name = 'modifier.defaults';

  excludedSchemaTypes: SchemaItem[] = [];

  constructor(props: Omit<Partial<DefaultFieldsModifier>, 'name' | 'modify'>) {
    this.excludedSchemaTypes = props.excludedSchemaTypes ?? [];
  }

  merge(other: DefaultFieldsModifier) {
    this.excludedSchemaTypes.push(...other.excludedSchemaTypes);
  }

  modify(
    schema: SchemaTypeDefinition,
    descriptors: ContentDescriptor[],
    featureDescriptors: FeatureDescriptor[],
  ): SchemaTypeDefinition {
    const anySchema = schema as any;
    const excludedSchemaTypes = this.excludedSchemaTypes.map((x) => x.type);
    if (!anySchema.fields || excludedSchemaTypes.includes(anySchema.name)) {
      return schema;
    }

    anySchema.groups = [
      {
        name: 'main',
        title: 'Main',
      },
      {
        name: 'configuration',
        title: 'Configuration',
      },
    ] as FieldGroup[];

    const defaultFields = [
      this.buildFieldWithContentDescriptors(
        layoutField(),
        descriptors,
        (d) => d.layouts,
      ),
      this.buildModifierField(featureDescriptors),
      analyticsField(),
    ];

    for (let field of defaultFields) {
      if (anySchema.fields.find((f: any) => f.name === field.name)) {
        throw new Error(
          `"${field.name}" is a default field and should not be included. It will be injected automatically.`,
        );
      }

      anySchema.fields.push(field);
    }

    return anySchema;
  }

  private buildModifierField(
    descriptors: FeatureDescriptor[],
  ): FieldDefinition {
    if (builtModifierField != null) {
      return builtModifierField;
    }

    const field = modifiersField();
    const contentModifiers = flatMap(
      descriptors,
      (d) => d.contentModifiers ?? [],
    );
    const modifiers = uniqBy(contentModifiers, (x) => x.name);

    // @ts-ignore
    field.of = modifiers;

    // @ts-ignore
    field.options.insertMenu.groups = buildGroupsFromFeatureDescriptors(
      descriptors,
      (d) => (d.contentModifiers ?? []).map((x) => x.name),
    );

    builtModifierField = field;
    return builtModifierField;
  }

  private buildFieldWithContentDescriptors(
    field: any,
    descriptors: ContentDescriptor[],
    fn: (descriptor: ContentDescriptor) => any[],
  ) {
    const schemas: SchemaTypeDefinition[] = flatMap(descriptors, fn);
    field.of = schemas;

    field.options.insertMenu.groups = buildGroupsFromContentDescriptors(
      descriptors,
      (d) => fn(d).map((x) => x.name),
    );

    return field;
  }
}
