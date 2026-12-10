import { TerminalIcon } from '@sanity/icons/Terminal';
import { Card, Stack, Text } from '@sanity/ui';
import { type Tool, useSchema } from 'sanity';

function ExplorerPanel() {
  const schema = useSchema();

  return (
    <Stack gap={2}>
      {schema.getTypeNames().map((type) => (
        <Card key={type} padding={[4, 2, 4, 2]} radius={2} shadow={1}>
          <Text>{type}</Text>
        </Card>
      ))}
    </Stack>
  );
}

export function explorerTool(_options?: unknown): Tool {
  return {
    title: 'Vyuh Explorer',
    name: 'vyuh-explorer',
    icon: TerminalIcon,
    component: ExplorerPanel,
  };
}
