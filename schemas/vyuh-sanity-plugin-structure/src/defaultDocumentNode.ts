import type { DefaultDocumentNodeResolver } from 'sanity/structure';

export const defaultDocumentNode: DefaultDocumentNodeResolver = (
  S,
  { schemaType },
) => {
  switch (schemaType) {
    default:
      return S.document().views([S.view.form()]);
  }
};
