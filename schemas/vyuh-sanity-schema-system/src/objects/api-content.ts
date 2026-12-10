import { defineField, defineType, SchemaTypeDefinition } from 'sanity';
import {
  buildGroupsFromContentDescriptors,
  ContentDescriptor,
  ContentSchemaBuilder,
} from '@vyuh/sanity-schema-core';
import { flatMap } from 'lodash-es';
import { TbApi as Icon } from 'react-icons/tb';

export class APIContentDescriptor extends ContentDescriptor {
  static schemaType = 'vyuh.apiContent';

  configurations: SchemaTypeDefinition[];

  constructor(props: Partial<APIContentDescriptor>) {
    super(APIContentDescriptor.schemaType, props);

    this.configurations = props.configurations ?? [];
  }
}

export class APIContentSchemaBuilder extends ContentSchemaBuilder {
  private schema = defineType({
    type: 'object',
    name: APIContentDescriptor.schemaType,
    title: 'API Content',
    icon: Icon,
    fields: [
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
      }),
      defineField({
        name: 'showPending',
        title: 'Show Pending',
        description: 'Show visual feedback during the Pending state of the API',
        type: 'boolean',
        initialValue: false,
      }),
      defineField({
        name: 'showError',
        title: 'Show Error',
        description: 'Show visual feedback for the Error state of the API',
        type: 'boolean',
        initialValue: false,
      }),
    ],
    preview: {
      select: {
        configuration: 'configuration',
        showPending: 'showPending',
        showError: 'showError',
      },
      prepare({ configuration, showError, showPending }) {
        const first = configuration && configuration[0];
        return {
          title: `API Content (${first?.title ?? first?._type})`,
          subtitle: `showPending: ${showPending ?? false} | showError: ${showError ?? false}`,
        };
      },
    },
  });

  constructor() {
    super(APIContentDescriptor.schemaType);
  }

  build(descriptors: ContentDescriptor[]): SchemaTypeDefinition {
    const ds = descriptors as APIContentDescriptor[];
    const allConfigs = flatMap(ds, (d) => d.configurations);

    const configField: any = this.schema.fields.find(
      (f: any) => f.name === 'configuration',
    );

    configField.of = allConfigs;
    configField.options.insertMenu.groups = buildGroupsFromContentDescriptors(
      descriptors,
      (d) => (d as APIContentDescriptor).configurations.map((x) => x.name),
    );

    return this.schema;
  }
}
