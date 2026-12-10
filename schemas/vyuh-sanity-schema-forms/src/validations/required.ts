import { defineType } from 'sanity';
import { errorMessageField } from './util';

export const required = defineType({
  type: 'object',
  title: 'Required',
  name: 'formfield.validation.required',
  fields: [errorMessageField()],
  preview: {
    select: {
      errorMessage: 'errorMessage',
    },
    prepare(selection: any) {
      return {
        title: 'Required',
        subtitle: selection.errorMessage,
      };
    },
  },
});
