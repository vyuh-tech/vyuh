import { TerminalIcon } from '@sanity/icons';
import { Card, Stack, Text } from '@sanity/ui';
import { useSchema } from 'sanity';

export const explorerTool = (options: any) => {
  return {
    title: 'Vyuh Explorer',
    name: 'vyuh-explorer',
    icon: TerminalIcon,
    component: (props: any) => {
      const schema = useSchema();
      const types = schema.getTypeNames();

      return (
        <Stack space={2}>
          {types.map((type) => (
            <Card padding={[4, 2, 4, 2]} radius={2} shadow={1}>
              <Text>{type}</Text>
            </Card>
          ))}
        </Stack>
      );
    },
  };
};
