import { defineField } from 'sanity';
import { PathInput } from './PathInput';

export const linkComboFields = [
  defineField({
    name: 'linkType',
    type: 'string',
    title: 'Link Type',
    options: {
      layout: 'radio',
      list: [
        { value: 'url', title: 'Url' },
        { value: 'route', title: 'Route' },
      ],
    },
    initialValue: 'url',
  }),
  defineField({
    name: 'url',
    type: 'url',
    title: 'Url',
    description: (
      <div>
        Url to navigate to.
        <ul>
          <li>
            Use a Url if you want to use a <b>Conditional Route</b>.
          </li>
          <li>
            Web Urls must start with <code>http://</code> or{' '}
            <code>https://</code>.
          </li>
          <li>
            This can be used in conjunction with the{' '}
            <code>CMS Path Resolver</code> for template routes.
          </li>
        </ul>
      </div>
    ),
    components: {
      input: PathInput,
    },
    hidden: (context) => context.parent?.linkType !== 'url',
    validation: (Rule) =>
      Rule.custom((value, context) => {
        // @ts-ignore
        return context.parent.linkType === 'url' && value === undefined
          ? 'Url is required'
          : true;
      }).uri({
        allowRelative: true,
        scheme: ['http', 'https', 'sms', 'tel', 'mailto'],
      }),
  }),
  defineField({
    name: 'route',
    title: 'Route',
    type: 'reference',
    to: [{ type: 'vyuh.route' }, { type: 'vyuh.conditionalRoute' }],
    weak: true,
    hidden: (context) => context.parent?.linkType !== 'route',
    validation: (Rule) =>
      Rule.custom((value, context) => {
        // @ts-ignore
        return context.parent.linkType === 'route' && value === undefined
          ? 'Route is required'
          : true;
      }),
  }),
];
