import { defineField, defineType, SchemaTypeDefinition } from 'sanity';
import {
  buildGroupsFromContentDescriptors,
  ContentDescriptor,
  ContentSchemaBuilder,
  DefaultFieldGroupName,
  SchemaItem,
} from '@vyuh/sanity-schema-core';
import { flatMap } from 'lodash-es';
import { BsFile as RouteIcon } from 'react-icons/bs';
import { regionObject } from '../region';

export class RouteDescriptor extends ContentDescriptor {
  static schemaType = 'vyuh.route';

  routeTypes: SchemaTypeDefinition[];
  regionItems: SchemaItem[];
  lifecycleHandlers: SchemaTypeDefinition[];

  constructor(props: Partial<Omit<RouteDescriptor, 'schemaType'>>) {
    super(RouteDescriptor.schemaType, props);

    this.regionItems = props.regionItems ?? [];
    this.lifecycleHandlers = props.lifecycleHandlers ?? [];
    this.routeTypes = props.routeTypes ?? [];
  }
}

export class RouteSchemaBuilder extends ContentSchemaBuilder {
  constructor() {
    super(RouteDescriptor.schemaType);
  }

  private schema = defineType({
    name: RouteDescriptor.schemaType,
    title: 'Route',
    type: 'document',
    icon: RouteIcon,
    fields: [
      defineField({
        name: 'title',
        title: 'Title',
        type: 'string',
        group: DefaultFieldGroupName.main,
      }),
      defineField({
        name: 'routeType',
        title: 'Route Type',
        group: DefaultFieldGroupName.main,
        type: 'array',
        of: [],
      }),
      defineField({
        name: 'path',
        title: 'Path',
        type: 'url',
        validation: (Rule) =>
          Rule.required().uri({ allowRelative: true, relativeOnly: true }),
        group: DefaultFieldGroupName.main,
      }),
      defineField({
        title: 'Category',
        name: 'category',
        type: 'reference',
        to: [{ type: 'vyuh.category' }],
        group: DefaultFieldGroupName.main,
      }),
      defineField({
        name: 'regions',
        title: 'Regions',
        type: 'array',
        of: [regionObject as any],
        group: DefaultFieldGroupName.main,
      }),
      defineField({
        name: 'lifecycleHandlers',
        title: 'Lifecycle Handlers',
        description:
          'The set of lifecycle handlers to use while this route is active',
        type: 'array',
        of: [],
        group: DefaultFieldGroupName.configuration,
      }),
    ],
    preview: {
      select: {
        title: 'title',
        path: 'path',
      },
      prepare(selection: any) {
        return {
          title: selection.title,
          subtitle: selection.path,
        };
      },
    },
  });

  build(descriptors: ContentDescriptor[]): SchemaTypeDefinition {
    const ds = descriptors as RouteDescriptor[];

    // Items
    const allItems = flatMap(ds, (d) => d.regionItems);

    const regionField: any = this.schema.fields.find(
      (f) => f.name === 'regions',
    );
    const regionType: any = (regionField!['of'] as any[])[0];

    const itemsField = regionType.fields.find((f: any) => f.name === 'items');
    itemsField.of = allItems;
    itemsField.options.insertMenu.groups = buildGroupsFromContentDescriptors(
      descriptors,
      (d) => (d as RouteDescriptor).regionItems.map((x) => x.type),
    );

    // Init Configurations
    const initConfigs = flatMap(ds, (d) => d.lifecycleHandlers);
    const initConfigsField: any = this.schema.fields.find(
      (f) => f.name === 'lifecycleHandlers',
    );
    initConfigsField.of = initConfigs;

    // Route Types
    const routeTypes = flatMap(ds, (d) => d.routeTypes);
    const routeTypeField: any = this.schema.fields.find(
      (f) => f.name === 'routeType',
    );
    routeTypeField.of = routeTypes;

    return this.schema;
  }
}
