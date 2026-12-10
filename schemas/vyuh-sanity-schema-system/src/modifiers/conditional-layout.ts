import {
  buildGroupsFromContentDescriptors,
  ContentDescriptor,
  ContentSchemaModifier,
  FeatureDescriptor,
} from '@vyuh/sanity-schema-core';
import { defineField, defineType, SchemaTypeDefinition } from 'sanity';
import { BsLayoutWtf as Icon } from 'react-icons/bs';

export class ConditionalLayoutModifier implements ContentSchemaModifier {
  readonly name = 'modifier.conditionalLayout';

  merge(other: ConditionalLayoutModifier) {}

  modify(
    schema: SchemaTypeDefinition,
    descriptors: ContentDescriptor[],
    featureDescriptors: FeatureDescriptor[],
  ): SchemaTypeDefinition {
    const anySchema = schema as any;
    const layoutField = anySchema.fields.find((f: any) => f.name === 'layout');
    if (!layoutField || layoutField.of.length === 0) {
      return anySchema;
    }

    const layoutGroups = buildGroupsFromContentDescriptors(descriptors, (d) =>
      d.layouts.map((layout) => layout.name),
    );

    const conditionalLayout = createConditionalLayoutConfiguration(
      anySchema.name,
      layoutField.of,
      layoutGroups,
    );

    // Add the conditional layout at the end
    layoutField.of.push(conditionalLayout);

    return anySchema;
  }
}

function createConditionalLayoutConfiguration(
  contentType: string,
  layouts: SchemaTypeDefinition[],
  layoutGroups: { name: string; of: string[] }[],
): SchemaTypeDefinition {
  const caseItem: SchemaTypeDefinition = defineType({
    type: 'object',
    // @ts-ignore
    fields: [
      defineField({
        name: 'value',
        title: 'Value',
        type: 'string',
      }),
      defineField({
        name: 'item',
        title: 'Item',
        type: 'array',
        // @ts-ignore
        of: [...layouts],
        validation: (Rule) => Rule.length(1),
        options: {
          insertMenu: {
            groups: layoutGroups,
          },
        },
      }),
    ],
  });

  const layoutSchema: SchemaTypeDefinition = defineType({
    name: `${contentType}.layout.conditional`,
    title: 'Conditional Layout',
    type: 'object',
    icon: Icon,
    fields: [
      defineField({
        name: 'title',
        title: 'Title',
        type: 'string',
      }),
      defineField({
        name: 'condition',
        title: 'Condition',
        type: 'vyuh.condition',
      }),
      defineField({
        name: 'defaultCase',
        title: 'Default Case',
        description: 'Default case to use when the condition evaluation fails',
        type: 'string',
      }),
      defineField({
        name: 'cases',
        title: 'Cases',
        type: 'array',
        of: [caseItem],
      }),
    ],
    preview: {
      select: {
        title: 'title',
        condition: 'condition',
        cases: 'cases',
        defaultCase: 'defaultCase',
      },
      prepare(props) {
        const cases = props.cases.map((c: any) => c.value).join(', ');
        const defaultCase = props.defaultCase ?? '';
        return {
          title: `Conditional Layout (${props.title ?? 'Untitled'})`,
          subtitle: `[${cases}] (default: ${defaultCase})`,
        };
      },
    },
  });

  return layoutSchema;
}
