import ts from '@typescript-eslint/eslint-plugin';

export default [
  { ignores: ['dist/**'] },
  ...ts.configs['flat/recommended'],
];
