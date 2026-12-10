import { FaUserCheck as Icon } from 'react-icons/fa6';

export const userAuthenticated = {
  type: 'object',
  name: 'vyuh.condition.userAuthenticated',
  title: 'User Authenticated',
  icon: Icon,
  fields: [
    {
      name: 'title',
      title: 'Title',
      type: 'string',
      description: (
        <div>
          Returns the current authentication state as one of:
          <ul>
            <li>true</li>
            <li>false</li>
          </ul>
        </div>
      ),
      initialValue: 'User Authenticated',
      readonly: true,
    },
  ],
};
