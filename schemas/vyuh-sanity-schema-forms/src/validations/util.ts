import { defineField } from 'sanity';

export const errorMessageField = () =>
  defineField({
    name: 'errorMessage',
    type: 'string',
    title: 'Error Message',
    description: 'The message to show when the validation fails',
  });
