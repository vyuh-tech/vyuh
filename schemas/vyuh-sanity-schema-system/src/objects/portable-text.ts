import { flatMap } from 'lodash-es';
import { defineField, defineType, SchemaTypeDefinition } from 'sanity';
import {
  ContentDescriptor,
  ContentSchemaBuilder,
  SchemaItem,
} from '@vyuh/sanity-schema-core';
import { GrTextWrap as Icon } from 'react-icons/gr';

export class PortableTextDescriptor extends ContentDescriptor {
  static schemaType = 'vyuh.portableText';

  annotations: SchemaTypeDefinition[];
  blocks: SchemaItem[];

  constructor(props: Partial<PortableTextDescriptor>) {
    super(PortableTextDescriptor.schemaType, props);

    this.annotations = props.annotations ?? [];
    this.blocks = props.blocks ?? [];
  }
}

export class PortableTextSchemaBuilder extends ContentSchemaBuilder {
  constructor() {
    super(PortableTextDescriptor.schemaType);
  }

  private schema: SchemaTypeDefinition = defineType({
    title: 'Portable Text',
    name: PortableTextDescriptor.schemaType,
    type: 'object',
    icon: Icon,
    fields: [
      defineField({
        name: 'blocks',
        type: 'array',
        of: [
          {
            title: 'Block',
            type: 'block',
            styles: [
              {
                title: 'Normal',
                value: 'normal',
              },
              {
                title: 'H1',
                value: 'h1',
              },
              {
                title: 'H2',
                value: 'h2',
              },
              {
                title: 'H3',
                value: 'h3',
              },
              {
                title: 'H4',
                value: 'h4',
              },
              {
                title: 'H5',
                value: 'h5',
              },
              {
                title: 'H6',
                value: 'h6',
              },
              {
                title: 'Quote',
                value: 'blockquote',
              },
            ],
            lists: [
              {
                title: 'Bullet',
                value: 'bullet',
              },
              {
                title: 'Number',
                value: 'number',
              },
            ],
            // Marks let you mark up inline text in the block editor.
            marks: {
              // Decorators usually describe a single property – e.g. a typographic
              // preference or highlighting by editors.
              decorators: [
                {
                  title: 'Strong',
                  value: 'strong',
                },
                {
                  title: 'Emphasis',
                  value: 'em',
                },
                {
                  title: 'Strike Through',
                  value: 'strike-through',
                },
                {
                  title: 'Code',
                  value: 'code',
                },
                {
                  title: 'Underline',
                  value: 'underline',
                },
              ],
              // Annotations can be any object structure – e.g. a link or a footnote.
              annotations: [],
            },
          },
        ],
      }),
    ],
    preview: {
      select: {
        blocks: 'blocks',
      },
      prepare(selection: any) {
        const block = selection.blocks?.find((b: any) => b._type === 'block');
        const title = block?.children?.find(
          (c: any) => c._type === 'span',
        )?.text;
        return {
          title: `Portable Text`,
          subtitle: `Blocks: ${selection.blocks?.length ?? 0} | Content: ${title ?? '---'}`,
        };
      },
    },
  });

  build(descriptors: ContentDescriptor[]) {
    const ds = descriptors as PortableTextDescriptor[];

    const annotations = flatMap(ds, (d) => d.annotations);

    const blocks: SchemaItem[] = flatMap(ds, (d) => d.blocks);

    const schema = this.schema as any;
    const field = schema.fields.find((t: any) => t.name === 'blocks');
    const block = field.of.find((t: any) => t.type == 'block');
    block.marks.annotations = annotations;

    field.of.push(...blocks);
    return schema;
  }
}
