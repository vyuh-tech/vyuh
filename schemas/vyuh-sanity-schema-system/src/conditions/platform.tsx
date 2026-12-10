import { defineField, defineType } from 'sanity';
import { MdDevices as Icon } from 'react-icons/md';

export const platform = defineType({
  name: 'vyuh.condition.platform',
  title: 'Current Platform',
  type: 'object',
  icon: Icon,
  fields: [
    defineField({
      name: 'title',
      type: 'string',
      title: 'Title',
      description: (
        <div>
          Returns the current platform as one of:
          <ul>
            <li>ios</li>
            <li>android</li>
            <li>web</li>
          </ul>
        </div>
      ),
      initialValue: 'Current Platform',
      readOnly: true,
    }),
  ],
});
