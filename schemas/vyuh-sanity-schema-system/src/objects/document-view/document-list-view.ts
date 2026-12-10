import { defineField, defineType, SchemaTypeDefinition } from 'sanity';
import {
  buildGroupsFromContentDescriptors,
  ContentDescriptor,
  ContentSchemaBuilder,
} from '@vyuh/sanity-schema-core';
import { HiDocumentDuplicate as Icon } from 'react-icons/hi2';
import { flatMap } from 'lodash-es';

// content descriptor for document
export class DocumentListDescriptor extends ContentDescriptor {
  static schemaType = 'vyuh.document.list';

  queryConfigurations: SchemaTypeDefinition[] = [];
  listItemConfigurations: SchemaTypeDefinition[] = [];

  constructor(props: Partial<DocumentListDescriptor>) {
    super(DocumentListDescriptor.schemaType, props);

    this.queryConfigurations = props.queryConfigurations ?? [];
    this.listItemConfigurations = props.listItemConfigurations ?? [];
  }
}

export class DocumentListSchemaBuilder extends ContentSchemaBuilder {
  private schema = defineType({
    name: DocumentListDescriptor.schemaType,
    title: 'Document List',
    type: 'object',
    icon: Icon,
    fields: [
      defineField({
        name: 'title',
        title: 'Title',
        type: 'string',
      }),
      defineField({
        name: 'query',
        title: 'Query Configuration',
        type: 'array',
        of: [],
        options: {
          insertMenu: {
            groups: [],
          },
        },
        validation: (Rule) => Rule.required().length(1),
      }),
      defineField({
        name: 'listItem',
        title: 'List Item Configuration',
        type: 'array',
        of: [],
        options: {
          insertMenu: {
            groups: [],
          },
        },
        validation: (Rule) => Rule.required().length(1),
      }),
    ],
    preview: {
      select: {
        title: 'title',
        query: 'query',
        listItem: 'listItem',
      },
      prepare({ title, query, listItem }) {
        const queryConfig = query && query[0];
        const listItemConfig = listItem && listItem[0];

        return {
          title: `Document List (${title ?? '---'})`,
          subtitle: `Query: ${queryConfig?._type ?? '---'} | List Item: ${listItemConfig?._type ?? '---'}`,
        };
      },
    },
  });

  constructor() {
    super(DocumentListDescriptor.schemaType);
  }

  build(descriptors: ContentDescriptor[]): SchemaTypeDefinition {
    const ds = descriptors as DocumentListDescriptor[];

    // Query Configurations
    const queryConfigs = flatMap(ds, (d) => d.queryConfigurations);
    const queryConfigField: any = this.schema.fields.find(
      (f: any) => f.name === 'query',
    );
    queryConfigField.of = queryConfigs;
    queryConfigField.options.insertMenu.groups =
      buildGroupsFromContentDescriptors(descriptors, (d: any) =>
        (d as DocumentListDescriptor).queryConfigurations.map((x) => x.type),
      );

    // List Item Configurations
    const listItemConfigs = flatMap(ds, (d) => d.listItemConfigurations);
    const listItemConfigField: any = this.schema.fields.find(
      (f: any) => f.name === 'listItem',
    );
    listItemConfigField.of = listItemConfigs;
    listItemConfigField.options.insertMenu.groups =
      buildGroupsFromContentDescriptors(descriptors, (d: any) =>
        (d as DocumentListDescriptor).listItemConfigurations.map((x) => x.type),
      );

    return this.schema;
  }
}
