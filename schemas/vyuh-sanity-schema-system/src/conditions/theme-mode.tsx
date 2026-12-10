import { defineField, defineType } from 'sanity';
import { CgDarkMode as Icon } from 'react-icons/cg';

export const themeMode = defineType({
  name: 'vyuh.condition.themeMode',
  title: 'Current Theme Mode',
  type: 'object',
  icon: Icon,
  fields: [
    defineField({
      name: 'title',
      type: 'string',
      title: 'Title',
      description: (
        <div>
          Returns the current theme mode as one of:
          <ul>
            <li>light</li>
            <li>dark</li>
          </ul>
        </div>
      ),
      initialValue: 'Current Theme Mode',
      readOnly: true,
    }),
  ],
});
