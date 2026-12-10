import { defineField, defineType, SchemaTypeDefinition } from 'sanity';
import { FaVideo as Icon } from 'react-icons/fa6';
import {
  ContentDescriptor,
  ContentSchemaBuilder,
} from '@vyuh/sanity-schema-core';

export class VideoDescriptor extends ContentDescriptor {
  static schemaType = 'vyuh.videoPlayer';

  constructor(props: Partial<ContentDescriptor>) {
    super(VideoDescriptor.schemaType, props);
  }
}

export class VideoContentBuilder extends ContentSchemaBuilder {
  constructor() {
    super(VideoDescriptor.schemaType);
  }

  private schema: SchemaTypeDefinition = defineType({
    name: VideoDescriptor.schemaType,
    title: 'Video Player',
    type: 'object',
    icon: Icon,
    fieldsets: [
      {
        name: 'controls',
        title: 'Controls',
        options: {
          columns: 2,
        },
      },
      {
        name: 'video',
        title: 'Video',
      },
    ],
    fields: [
      defineField({
        name: 'title',
        title: 'Title',
        description: 'A caption or a title that can be shown next to the video',
        type: 'string',
      }),
      defineField({
        name: 'linkType',
        type: 'string',
        title: 'Link Type',
        options: {
          layout: 'radio',
          list: [
            { value: 'url', title: 'Url' },
            { value: 'file', title: 'File' },
          ],
        },
        initialValue: 'url',
        fieldset: 'video',
      }),
      defineField({
        name: 'url',
        title: 'Url',
        type: 'url',
        hidden: (context) => context.parent?.linkType !== 'url',
        validation: (Rule) =>
          Rule.custom((value, context) => {
            // @ts-ignore
            return context.parent.linkType === 'url' && value === undefined
              ? 'Url is required'
              : true;
          }).uri({
            allowRelative: false,
            scheme: ['http', 'https'],
          }),
        fieldset: 'video',
      }),
      defineField({
        name: 'file',
        title: 'File',
        type: 'file',
        options: {
          accept: 'video/*',
        },
        hidden: (context) => context.parent?.linkType !== 'file',
        validation: (Rule) =>
          Rule.custom((value, context) => {
            // @ts-ignore
            return context.parent.linkType === 'file' && value === undefined
              ? 'File is required'
              : true;
          }),
        fieldset: 'video',
      }),
      defineField({
        name: 'loop',
        title: 'Loop',
        description: 'Loop the video after reaching the end.',
        type: 'boolean',
        initialValue: false,
        fieldset: 'controls',
      }),
      defineField({
        name: 'autoplay',
        title: 'Autoplay',
        description: 'Start playing the video automatically on launch.',
        type: 'boolean',
        initialValue: false,
        fieldset: 'controls',
      }),
      defineField({
        name: 'muted',
        title: 'Muted',
        description: 'Mute the video on launch.',
        type: 'boolean',
        initialValue: false,
        fieldset: 'controls',
      }),
    ],

    preview: {
      select: {
        url: 'url',
      },
      prepare({ url }) {
        return {
          title: 'Video Player',
          subtitle: `Url: ${url ?? '---'}`,
        };
      },
    },
  });

  build(descriptors: ContentDescriptor[]): SchemaTypeDefinition {
    return this.schema;
  }
}
