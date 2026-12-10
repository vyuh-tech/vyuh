import { defineField, defineType, SchemaTypeDefinition } from 'sanity';
import { FaCodeBranch as Icon } from 'react-icons/fa';
import { RxButton as CaseIcon } from 'react-icons/rx';

const caseAction: SchemaTypeDefinition = defineType({
  type: 'object',
  title: 'Case-specific Action',
  icon: CaseIcon,
  // @ts-ignore
  fields: [
    defineField({
      name: 'value',
      title: 'Value',
      type: 'string',
    }),
    defineField({
      name: 'action',
      title: 'Action',
      type: 'vyuh.action',
    }),
  ],
});

export const conditionalAction = defineType({
  name: 'vyuh.action.conditional',
  type: 'object',
  title: 'Conditional Action',
  icon: Icon,
  fields: [
    defineField({
      name: 'title',
      title: 'Title',
      type: 'string',
    }),
    defineField({
      name: 'condition',
      title: 'Condition',
      type: 'vyuh.condition',
    }),
    defineField({
      name: 'defaultCase',
      title: 'Default Case',
      description: 'Default case to use when the condition evaluation fails',
      type: 'string',
    }),
    defineField({
      name: 'cases',
      title: 'Cases',
      type: 'array',
      of: [caseAction],
    }),
  ],
  preview: {
    select: {
      title: 'title',
      condition: 'condition',
      cases: 'cases',
      defaultCase: 'defaultCase',
    },
    prepare(props) {
      const cases = props.cases.map((c: any) => c.value).join(', ');
      const defaultCase = props.defaultCase ?? '---';
      const title = props.title ? `(${props.title})` : '';
      return {
        title: `Conditional Action ${title}`,
        subtitle: `[${cases}] (default: ${defaultCase})`,
      };
    },
  },
});
