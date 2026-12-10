import { defineField, defineType, SchemaTypeDefinition } from 'sanity';
import {
  buildGroupsFromContentDescriptors,
  ContentDescriptor,
  ContentSchemaBuilder,
  DefaultFieldGroupName,
  SchemaItem,
} from '@vyuh/sanity-schema-core';
import { SiReacthookform as Icon } from 'react-icons/si';
import { flatMap } from 'lodash-es';

export class FormDescriptor extends ContentDescriptor {
  static schemaType = 'vyuh.form';

  items: SchemaItem[];

  constructor(props: Partial<FormDescriptor>) {
    super(FormDescriptor.schemaType, props);

    this.items = props.items ?? [];
  }
}

// @ts-ignore
export class FormSchemaBuilder extends ContentSchemaBuilder {
  // @ts-ignore
  private schema = defineType({
    type: 'object',
    name: FormDescriptor.schemaType,
    title: 'Form',
    icon: Icon,
    fields: [
      defineField({
        name: 'formId',
        title: 'Unique Form Id',
        description: 'A globally-unique ID to identify this form',
        type: 'string',
        validation: (Rule) => Rule.required(),
        group: DefaultFieldGroupName.main,
      }),
      defineField({
        name: 'title',
        title: 'Title',
        type: 'string',
        group: DefaultFieldGroupName.main,
      }),
      defineField({
        name: 'description',
        title: 'Description',
        type: 'string',
        group: DefaultFieldGroupName.main,
      }),
      defineField({
        name: 'initAction',
        title: 'Init Action',
        description: 'The action to be executed when the form is initialized',
        type: 'vyuh.action',
        group: DefaultFieldGroupName.main,
        options: {
          collapsible: true,
          collapsed: true,
        },
      }),
      defineField({
        name: 'items',
        title: 'Items',
        type: 'array',
        of: [],
        group: DefaultFieldGroupName.main,
        options: {
          insertMenu: {
            groups: [],
          },
        },
      }),
      defineField({
        name: 'autovalidateMode',
        title: 'Auto Validate Mode',
        type: 'string',
        group: DefaultFieldGroupName.main,
        initialValue: 'disabled',
        options: {
          list: [
            { title: 'Disabled', value: 'disabled' },
            { title: 'On User Interaction', value: 'onUserInteraction' },
            { title: 'Always', value: 'always' },
            { title: 'On Unfocus', value: 'onUnfocus' },
          ],
        },
      }),
    ],
    preview: {
      select: {
        title: 'title',
        items: 'items',
        autovalidateMode: 'autovalidateMode',
      },
      prepare({ title, items, autovalidateMode }: any) {
        const formItems = items ?? [];

        return {
          title: `Form (${title ?? '---'})`,
          subtitle: `Items: ${formItems.length} | Autovalidate Mode: ${autovalidateMode ?? '---'}`,
        };
      },
    },
  });

  constructor() {
    super(FormDescriptor.schemaType);
  }

  // @ts-ignore
  build(descriptors: ContentDescriptor[]): SchemaTypeDefinition {
    const ds = descriptors as FormDescriptor[];
    const allItems = flatMap(ds, (d) => d.items);

    const itemsField: any = this.schema.fields.find(
      (f: any) => f.name === 'items',
    );
    itemsField.of = allItems;
    itemsField.options.insertMenu.groups = buildGroupsFromContentDescriptors(
      descriptors,
      (d) => (d as FormDescriptor).items.map((x) => x.type),
    );

    return this.schema;
  }
}
