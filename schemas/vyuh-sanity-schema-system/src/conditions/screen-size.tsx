import { defineField, defineType } from 'sanity';
import { BsFullscreen as Icon } from 'react-icons/bs';

export const screenSize = defineType({
  name: 'vyuh.condition.screenSize',
  title: 'Current Screen Size',
  type: 'object',
  icon: Icon,
  fields: [
    defineField({
      name: 'title',
      type: 'string',
      title: 'Title',
      description: (
        <div>
          Returns the current screen size as one of:
          <ul>
            <li>small</li>
            <li>medium</li>
            <li>large</li>
            <li>xlarge</li>
          </ul>
        </div>
      ),
      initialValue: 'Current Screen Size',
      readOnly: true,
    }),
  ],
});
