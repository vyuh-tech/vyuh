import {
  buildGroupsFromContentDescriptors,
  ContentDescriptor,
  ContentSchemaBuilder,
} from '@vyuh/sanity-schema-core';
import { defineField, defineType, SchemaTypeDefinition } from 'sanity';
import { FaLayerGroup as Icon } from 'react-icons/fa6';
import { flatMap } from 'lodash-es';

export class StepFormDescriptor extends ContentDescriptor {
  static schemaType = 'vyuh.stepForm';

  controllers: SchemaTypeDefinition[];

  constructor(props: Partial<StepFormDescriptor> = {}) {
    super(StepFormDescriptor.schemaType, props);

    this.controllers = props.controllers ?? [];
  }
}

// @ts-ignore
export class StepFormSchemaBuilder extends ContentSchemaBuilder {
  private schema = defineType({
    type: 'object',
    name: 'vyuh.stepForm',
    title: 'Step Form',
    icon: Icon,
    fields: [
      defineField({
        name: 'title',
        title: 'Title',
        type: 'string',
      }),
      defineField({
        name: 'trackProgress',
        title: 'Track Progress',
        description: 'Track the completion progress of the step form',
        type: 'string',
        initialValue: 'all',
        options: {
          list: [
            { title: 'None', value: 'none' },
            { title: 'All', value: 'all' },
            { title: 'Only Required Fields', value: 'required' },
          ],
        },
      }),
      defineField({
        name: 'allowDrafts',
        title: 'Allow Drafts',
        description: 'Should the form allow saving drafts?',
        type: 'boolean',
        initialValue: true,
      }),
      defineField({
        name: 'isSequential',
        title: 'Sequential',
        description:
          'Should the form steps be sequential or allow random access?',
        type: 'boolean',
        initialValue: false,
      }),
      defineField({
        name: 'showStepStatus',
        title: 'Show Step Status',
        description: 'Show the status of each step in the form.',
        type: 'boolean',
        initialValue: false,
      }),
      defineField({
        name: 'steps',
        title: 'Steps',
        type: 'array',
        // @ts-ignore
        of: [{ type: 'vyuh.form' }],
      }),
      defineField({
        name: 'controller',
        title: 'Controller',
        description:
          'Controller to manage the form. This is used at runtime to load data, save drafts and submit to the server.',
        type: 'array',
        of: [],
        validation: (Rule: any) => Rule.required().length(1),
        options: {
          insertMenu: {
            groups: [],
          },
        },
      }),
      defineField({
        name: 'submitAction',
        title: 'Submit Action',
        description: 'The action to invoke after a successful form submission',
        type: 'vyuh.action',
      }),
    ],
    preview: {
      select: {
        title: 'title',
        steps: 'steps',
        trackProgress: 'trackProgress',
        controller: 'controller',
      },
      prepare(props) {
        const controller = (props.controller ?? []) as any[];

        return {
          title: `Step Form (${props.title ?? ''})`,
          subtitle: `Steps: ${props.steps?.length ?? 0} | Show Progress: ${props.trackProgress ?? 'none'} | Controller: ${controller[0]?._type ?? '---'}`,
        };
      },
    },
  });

  constructor() {
    super(StepFormDescriptor.schemaType);
  }

  // @ts-ignore
  build(descriptors: ContentDescriptor[]): SchemaTypeDefinition {
    const ds = descriptors as StepFormDescriptor[];
    const controllers = flatMap(ds, (d) => d.controllers);

    const controllerField: any = this.schema.fields.find(
      (f: any) => f.name === 'controller',
    );
    controllerField.of = controllers;
    controllerField.options.insertMenu.groups =
      buildGroupsFromContentDescriptors(descriptors, (d) =>
        (d as StepFormDescriptor).controllers.map((x) => x.type),
      );

    return this.schema;
  }
}
