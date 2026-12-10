import { defineConfig } from 'sanity';
import { vyuh } from '@vyuh/sanity-plugin-structure';
import { explorerTool } from './explorer.tsx';
import { features } from './features.ts';

export default defineConfig({
  name: 'default',
  title: 'Vyuh Studio smoke',
  projectId: 'vyuhdemo',
  dataset: 'compatibility',
  plugins: [vyuh({ features })],
  tools: [explorerTool()],
});
