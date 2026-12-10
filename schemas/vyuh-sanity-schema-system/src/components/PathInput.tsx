import { set, StringInputProps, unset, useClient } from 'sanity';
import { ReactElement, useCallback, useEffect, useState } from 'react';
import { Box, Card, Flex, Stack, Text } from '@sanity/ui';
import { Autocomplete } from '@sanity/ui/autocomplete';
import { DocumentIcon } from '@sanity/icons/Document';
import { LinkIcon } from '@sanity/icons/Link';
import { SearchIcon } from '@sanity/icons/Search';
import { uniqBy } from 'lodash-es';

const clientOptions = {
  apiVersion: '2024-10-01',
};

// Search for routes by path or title
// Returns a maximum of 10 results
const pathQuery = `
  *[_type == "vyuh.route" && (path match "*" + $searchText + "*" || title match "*" + $searchText + "*")]
  | order(path asc)
  { path, title }[0..10]
`;

type PathItem = {
  value: string;
  title: string;
  valid: boolean;
};

type QueryResultItem = {
  path: string;
  title: string;
};

// Note
// =====
// The options for Autocomplete MUST include a "value" property
// which is used to set the value of the input field.
function resultTransform(results: QueryResultItem[]) {
  const uniqueResults = uniqBy(results, (x) => x.path);

  return uniqueResults.map((result) => ({
    value: result.path,
    title: result.title,
    valid: true,
  }));
}

const fallbackValue = (query: string) => ({
  value: query,
  title: query,
  valid: false,
});

export function PathInput(props: StringInputProps): ReactElement {
  const { onChange } = props;
  const [options, setOptions] = useState<PathItem[]>([]);
  const [query, setQuery] = useState('');
  const [loading, setLoading] = useState(false);

  const handleChange = useCallback(
    (value?: string) => {
      onChange(value ? set(value) : unset());
    },
    [onChange],
  );

  const handleQueryChange = useCallback((query: string | null) => {
    setQuery(query ?? '');
  }, []);

  const client = useClient(clientOptions);

  useEffect(() => {
    const fetchOptions = async () => {
      if (!query) {
        setOptions([]);
        setLoading(false);
      } else {
        try {
          setLoading(true);

          const routes = await client.fetch(pathQuery, { searchText: query });

          const results =
            routes.length > 0
              ? resultTransform(routes)
              : [fallbackValue(query)];

          setOptions(results);
        } finally {
          setLoading(false);
        }
      }
    };

    // @ts-ignore
    fetchOptions();
  }, [query]);

  return (
    <Autocomplete
      id={props.id}
      loading={loading}
      filterOption={(query, option) => true}
      icon={SearchIcon}
      options={options}
      onChange={handleChange}
      onQueryChange={handleQueryChange}
      placeholder={'Search for a path or specify an external URL'}
      renderOption={(option: PathItem) => (
        <Card as="button">
          <Flex>
            <Flex padding={1} align={'center'} justify={'center'}>
              {option.valid ? (
                <DocumentIcon width={24} height={24} />
              ) : (
                <LinkIcon width={24} height={24} />
              )}
            </Flex>
            <Stack padding={1} flex={1}>
              <Box padding={1}>
                <Text>{option.value}</Text>
              </Box>
              <Box padding={1}>
                <Text size={0} muted={true}>
                  {option.title}
                </Text>
              </Box>
            </Stack>
          </Flex>
        </Card>
      )}
      value={props.value}
      renderValue={(value, option: any) => option?.value ?? value}
    />
  );
}
