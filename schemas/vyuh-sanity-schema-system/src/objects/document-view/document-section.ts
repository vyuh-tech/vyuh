import { defineField, defineType, SchemaTypeDefinition } from 'sanity';
import {
  buildGroupsFromContentDescriptors,
  ContentDescriptor,
  ContentSchemaBuilder,
} from '@vyuh/sanity-schema-core';
import { HiMiniDocumentText as Icon } from 'react-icons/hi2';
import { flatMap } from 'lodash-es';

// content descriptor for document
export class DocumentSectionDescriptor extends ContentDescriptor {
  static schemaType = 'vyuh.document.section';

  configurations: SchemaTypeDefinition[] = [];

  constructor(props: Partial<DocumentSectionDescriptor>) {
    super(DocumentSectionDescriptor.schemaType, props);

    this.configurations = props.configurations ?? [];
  }
}

export class DocumentSectionSchemaBuilder extends ContentSchemaBuilder {
  private schema = defineType({
    name: DocumentSectionDescriptor.schemaType,
    title: 'Document Section',
    type: 'object',
    icon: Icon,
    fields: [
      defineField({
        name: 'title',
        title: 'Title',
        type: 'string',
      }),
      defineField({
        name: 'configuration',
        title: 'Configuration',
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
        configuration: 'configuration',
      },
      prepare({ title, configuration }) {
        const config = configuration && configuration[0];

        return {
          title: `Document Section (${title ?? '---'})`,
          subtitle: `Configuration: ${config?._type ?? '---'}`,
        };
      },
    },
  });

  constructor() {
    super(DocumentSectionDescriptor.schemaType);
  }

  build(descriptors: ContentDescriptor[]): SchemaTypeDefinition {
    const ds = descriptors as DocumentSectionDescriptor[];

    // Query Configurations
    const configs = flatMap(ds, (d) => d.configurations);
    const configField: any = this.schema.fields.find(
      (f: any) => f.name === 'configuration',
    );
    configField.of = configs;
    configField.options.insertMenu.groups = buildGroupsFromContentDescriptors(
      descriptors,
      (d: any) =>
        (d as DocumentSectionDescriptor).configurations.map((x) => x.type),
    );

    return this.schema;
  }
}
