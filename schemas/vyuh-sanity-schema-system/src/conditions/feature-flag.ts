import { defineField, defineType } from 'sanity';
import { TbFlagCheck as Icon } from 'react-icons/tb';

export const featureFlag = defineType({
  name: 'vyuh.condition.featureFlag',
  title: 'Feature Flag Condition',
  type: 'object',
  icon: Icon,
  fields: [
    defineField({
      name: 'flagName',
      type: 'string',
      title: 'Flag Name',
      description: 'Name of the Feature Flag',
      validation: (Rule) => Rule.required(),
    }),
    defineField({
      name: 'dataType',
      type: 'string',
      title: 'Data Type',
      description: 'Data type used for the Feature Flag value',
      validation: (Rule) => Rule.required(),
      initialValue: 'string',
      options: {
        list: [
          { value: 'string', title: 'String' },
          { value: 'boolean', title: 'Boolean' },
          { value: 'number', title: 'Number' },
          { value: 'json', title: 'JSON' },
        ],
      },
    }),
  ],
  preview: {
    select: {
      flagName: 'flagName',
      dataType: 'dataType',
    },
    prepare(props) {
      return {
        title: 'Feature Flag',
        subtitle: `Name: ${props.flagName ?? '---'} | Type: ${props.dataType ?? '---'}`,
      };
    },
  },
});
