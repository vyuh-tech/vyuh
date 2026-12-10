import { defineField, defineType } from 'sanity';
import { RxComponentBoolean as Icon } from 'react-icons/rx';

export const boolean = defineType({
  name: 'vyuh.condition.boolean',
  title: 'Simple Boolean',
  type: 'object',
  icon: Icon,
  fields: [
    defineField({
      name: 'value',
      type: 'boolean',
      title: 'Value',
      description: (
        <div>
          Returns the boolean state as one of:
          <ul>
            <li>true</li>
            <li>false</li>
          </ul>
        </div>
      ),
    }),
    defineField({
      name: 'evaluationDelayInSeconds',
      type: 'number',
      title: 'Evaluation Delay in seconds',
      initialValue: 0,
      description:
        'A simulated delay on the Client side for evaluating this condition',
      validation: (Rule) => Rule.min(0).max(5).integer(),
      options: {
        list: [0, 1, 3, 5, 7, 10],
        layout: 'radio',
        direction: 'horizontal',
      },
    }),
  ],
  preview: {
    select: {
      value: 'value',
      evaluationDelayInSeconds: 'evaluationDelayInSeconds',
    },
    prepare(props) {
      const delay = props.evaluationDelayInSeconds ?? 0;
      const delayDescription = `${delay} ${delay === 1 ? 'second' : 'seconds'}`;

      return {
        title: 'Boolean',
        subtitle: `Value: ${props.value ?? false} | Delay: ${delayDescription}`,
      };
    },
  },
});
