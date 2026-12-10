import {
  ArrayOfType,
  defineField,
  defineType,
  SchemaTypeDefinition,
} from 'sanity';
import { AiOutlineApi as HandlerIcon } from 'react-icons/ai';

const nameValuePair: SchemaTypeDefinition = defineType({
  name: 'nameValuePair',
  title: 'Name-Value Pair',
  type: 'object',
  fields: [
    {
      name: 'name',
      title: 'Name',
      type: 'string',
    },
    {
      name: 'value',
      title: 'Value',
      type: 'string',
    },
  ],
});

export const jsonPath = defineType({
  type: 'object',
  name: 'vyuh.apiContent.configuration.jsonPath',
  title: 'JSON Path Configuration',
  icon: HandlerIcon,
  fieldsets: [
    { name: 'request', title: 'Request' },
    { name: 'response', title: 'Response' },
  ],
  fields: [
    defineField({
      name: 'title',
      title: 'Title',
      type: 'string',
    }),
    defineField({
      name: 'url',
      title: 'API Endpoint Url',
      type: 'url',
      fieldset: 'request',
      validation: (Rule) =>
        Rule.required().uri({
          allowRelative: false,
          scheme: ['https', 'http'],
        }),
    }),
    defineField({
      name: 'headers',
      title: 'Request Headers',
      type: 'array',
      of: [nameValuePair as ArrayOfType],
      fieldset: 'request',
    }),
    defineField({
      name: 'body',
      title: 'Request Body',
      type: 'array',
      of: [nameValuePair as ArrayOfType],
      fieldset: 'request',
    }),
    defineField({
      name: 'rootField',
      title: 'Root Field',
      description: 'JSON Path to the root field in the response',
      type: 'string',
      fieldset: 'response',
    }),
    defineField({
      name: 'fieldMap',
      title: 'Field Map',
      description: (
        <div>
          Map the display fields to the JSON Paths from the payload.
          <br />
          Refer to <a href={'https://jsonpath.com'}>https://jsonpath.com</a> for
          more details.
        </div>
      ),
      type: 'object',
      fieldset: 'response',
      fields: [
        defineField({
          name: 'title',
          title: 'Title',
          description: 'JSON Path expression to a "title" value',
          type: 'string',
        }),
        defineField({
          name: 'description',
          title: 'Description',
          description: 'JSON Path expression to a "description" value',
          type: 'string',
        }),
        defineField({
          name: 'imageUrl',
          title: 'Image Url',
          description: 'JSON Path expression to an "image url" value',
          type: 'string',
        }),
      ],
    }),
  ],
  preview: {
    select: {
      url: 'url',
    },
    prepare({ url }) {
      return {
        title: 'JSON Path',
        subtitle: `Url: ${url}`,
      };
    },
  },
});
