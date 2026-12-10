import { cloneDeepWith } from 'lodash-es';

// Builders are reused across Studio workspaces. Copy schema definitions before
// applying modifiers, while keeping callbacks and React component/element
// objects (including memo and forwardRef) by reference.
export function copySchema<T>(schema: T): T {
  return cloneDeepWith(schema, (value: unknown) => {
    if (value !== null && typeof value === 'object' && '$$typeof' in value) {
      return value;
    }
    return undefined;
  });
}
