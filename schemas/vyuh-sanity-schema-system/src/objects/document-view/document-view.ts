import { defineField, defineType, SchemaTypeDefinition } from 'sanity';
import {
  buildGroupsFromContentDescriptors,
  ContentDescriptor,
  ContentSchemaBuilder,
  SchemaItem,
} from '@vyuh/sanity-schema-core';
import { HiDocumentText as Icon } from 'react-icons/hi2';
import { flatMap } from 'lodash-es';

export class DocumentViewDescriptor extends ContentDescriptor {
  static schemaType = 'vyuh.document.view';

  documentTypes: SchemaItem[] = [];
  queryConfigurations: SchemaTypeDefinition[] = [];

  items: SchemaItem[] = [];

  constructor(props: Partial<DocumentViewDescriptor>) {
    super(DocumentViewDescriptor.schemaType, props);

    this.documentTypes = props.documentTypes ?? [];
    this.items = props.items ?? [];
    this.queryConfigurations = props.queryConfigurations ?? [];
  }
}

export class DocumentViewSchemaBuilder extends ContentSchemaBuilder {
  private schema = defineType({
    name: DocumentViewDescriptor.schemaType,
    title: 'Document View',
    type: 'object',
    icon: Icon,
    fieldsets: [
      {
        name: 'strategy',
        title: 'Strategy',
      },
    ],
    fields: [
      defineField({
        name: 'title',
        title: 'Title',
        type: 'string',
      }),
      defineField({
        name: 'loadStrategy',
        title: 'Load Strategy',
        description: 'How should the document be loaded?',
        type: 'string',
        options: {
          list: [
            { title: 'By Reference', value: 'reference' },
            { title: 'By Query', value: 'query' },
          ],
        },
        initialValue: 'reference',
        fieldset: 'strategy',
      }),
      defineField({
        name: 'reference',
        title: 'Document Reference',
        description: 'A fixed reference to a document that should be loaded',
        type: 'reference',
        weak: true,
        to: [],
        hidden: (context) => context.parent.loadStrategy !== 'reference',
        validation: (Rule) =>
          Rule.custom((value, context) => {
            // @ts-ignore
            return context.parent.loadStrategy === 'reference' &&
              value === undefined
              ? 'Document Reference is required'
              : true;
          }),
        fieldset: 'strategy',
      }),
      defineField({
        name: 'query',
        title: 'Document Query Configuration',
        description: 'A custom query configuration for loading the document.',
        type: 'array',
        of: [],
        options: {
          insertMenu: {
            groups: [],
          },
        },
        hidden: (context) => context.parent.loadStrategy !== 'query',
        validation: (Rule) =>
          Rule.custom((value, context) => {
            // @ts-ignore
            return context.parent.loadStrategy === 'query' &&
              value === undefined
              ? 'Query Configuration is required'
              : true;
          }).length(1),
        fieldset: 'strategy',
      }),
      defineField({
        name: 'items',
        title: 'Items',
        type: 'array',
        of: [],
        options: {
          insertMenu: {
            groups: [],
          },
        },
      }),
    ],
    preview: {
      select: {
        title: 'title',
        loadStrategy: 'loadStrategy',
      },
      prepare({ title, loadStrategy }) {
        return {
          title: `Document (${title ?? '---'})`,
          subtitle: `Load Strategy: ${loadStrategy ?? '---'}`,
        };
      },
    },
  });

  constructor() {
    super(DocumentViewDescriptor.schemaType);
  }

  build(descriptors: ContentDescriptor[]): SchemaTypeDefinition {
    const ds = descriptors as DocumentViewDescriptor[];

    // Document types
    const docTypes = flatMap(ds, (d) => d.documentTypes);
    const docTypesField: any = this.schema.fields.find(
      (f: any) => f.name === 'reference',
    );
    docTypesField.to =
      docTypes.length === 0 ? [{ type: 'vyuh.route' }] : docTypes;

    // Query Configurations
    const queryConfigs = flatMap(ds, (d) => d.queryConfigurations);
    const queryConfigField: any = this.schema.fields.find(
      (f: any) => f.name === 'query',
    );
    queryConfigField.of = queryConfigs;
    queryConfigField.options.insertMenu.groups =
      buildGroupsFromContentDescriptors(descriptors, (d: any) =>
        (d as DocumentViewDescriptor).queryConfigurations.map((x) => x.type),
      );

    // Content Items
    const itemConfigs = flatMap(ds, (d) => d.items);
    const itemsField: any = this.schema.fields.find((f) => f.name === 'items');
    itemsField.of = itemConfigs;
    itemsField.options.insertMenu.groups = buildGroupsFromContentDescriptors(
      descriptors,
      (d: any) => (d as DocumentViewDescriptor).items.map((x) => x.type),
    );

    return this.schema;
  }
}
