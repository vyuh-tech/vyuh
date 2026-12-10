import { defineField, defineType } from 'sanity';
import { errorMessageField } from './util';

export const email = defineType({
  type: 'object',
  title: 'Email',
  name: 'formfield.validation.text.email',
  fields: [errorMessageField()],
  preview: {
    select: {
      errorMessage: 'errorMessage',
    },
    prepare(selection: any) {
      return {
        title: 'Email',
        subtitle: selection.errorMessage,
      };
    },
  },
});

export const creditCard = defineType({
  type: 'object',
  title: 'Credit Card',
  name: 'formfield.validation.text.creditCard',
  fields: [errorMessageField()],
  preview: {
    select: {
      errorMessage: 'errorMessage',
    },
    prepare(selection: any) {
      return {
        title: 'Credit Card',
        subtitle: selection.errorMessage,
      };
    },
  },
});

export const ipAddress = defineType({
  type: 'object',
  title: 'IP Address',
  name: 'formfield.validation.text.ipAddress',
  fields: [errorMessageField()],
  preview: {
    select: {
      errorMessage: 'errorMessage',
    },
    prepare(selection: any) {
      return {
        title: 'IP Address',
        subtitle: selection.errorMessage,
      };
    },
  },
});

export const regex = defineType({
  type: 'object',
  title: 'RegEx Match',
  name: 'formfield.validation.text.regex',
  fields: [
    defineField({
      name: 'pattern',
      type: 'string',
      title: 'Regular Expression Pattern',
      description: 'A valid regex pattern using all the usual symbols',
    }),
    errorMessageField(),
  ],
  preview: {
    select: {
      pattern: 'pattern',
      errorMessage: 'errorMessage',
    },
    prepare(selection: any) {
      return {
        title: 'RegEx Match',
        subtitle: `Pattern: ${selection.pattern ?? '---'}, Message: ${selection.errorMessage}`,
      };
    },
  },
});

export const stringLength = defineType({
  type: 'object',
  title: 'Length',
  name: 'formfield.validation.text.length',
  fields: [
    defineField({
      name: 'operator',
      type: 'string',
      title: 'Operator',
      options: {
        list: [
          { value: 'min', title: 'Min (>=)' },
          { value: 'max', title: 'Max (<=)' },
          { value: 'equal', title: 'Equal (=)' },
        ],
      },
    }),
    defineField({
      name: 'length',
      type: 'number',
      title: 'Length',
      description: 'Number of characters in the string',
    }),
    errorMessageField(),
  ],
  preview: {
    select: {
      errorMessage: 'errorMessage',
      operator: 'operator',
      length: 'length',
    },
    prepare(selection: any) {
      return {
        title: 'Required',
        subtitle: `Length: ${selection.operator ?? '---'} ${selection.length ?? '---'} | Message: ${selection.errorMessage}`,
      };
    },
  },
});

export const url = defineType({
  type: 'object',
  title: 'Url',
  name: 'formfield.validation.text.url',
  fields: [
    defineField({
      name: 'protocols',
      type: 'array',
      of: [{ type: 'string' }],
      title: 'Protocols',
      initialValue: ['http', 'https', 'ftp'],
    }),
    defineField({
      name: 'hostWhitelist',
      type: 'array',
      of: [{ type: 'string' }],
      title: 'Host Whitelist',
      description: 'The set of allowed hosts',
    }),
    defineField({
      name: 'hostBlacklist',
      type: 'array',
      of: [{ type: 'string' }],
      title: 'Host Blacklist',
      description: 'The set of prohibited hosts',
    }),
    errorMessageField(),
  ],
  preview: {
    select: {
      errorMessage: 'errorMessage',
    },
    prepare(selection: any) {
      return {
        title: 'Url',
        subtitle: selection.errorMessage,
      };
    },
  },
});
