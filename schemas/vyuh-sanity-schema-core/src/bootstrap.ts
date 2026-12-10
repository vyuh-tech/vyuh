import { FeatureDescriptor, PluginSchemaBuilder } from './feature-descriptor';
import { flatMap } from 'lodash-es';
import { ContentPluginSchemaBuilder } from './plugins/content-plugin';
import { ActionPluginSchemaBuilder } from './plugins/action-plugin';
import { AnalyticsPluginSchemaBuilder } from './plugins/analytics-plugin';
import { ConditionPluginSchemaBuilder } from './plugins/condition-plugin';

const defaultPlugins: PluginSchemaBuilder[] = [
  new ContentPluginSchemaBuilder(),
  new ActionPluginSchemaBuilder(),
  new ConditionPluginSchemaBuilder(),
  new AnalyticsPluginSchemaBuilder(),
];

export function bootstrap(
  features?: FeatureDescriptor[],
  plugins: PluginSchemaBuilder[] = defaultPlugins,
) {
  const allFeatures = features ?? [];
  if (!allFeatures.length) {
    throw new Error(
      'No features found. Ensure you have at least one FeatureDescriptor in your features array.',
    );
  }

  const systemFeature = allFeatures.find((f) => f.name === 'system');
  if (!systemFeature) {
    throw new Error(
      `No "system" feature found. 
       Ensure you have a system feature in your features array.
       
       Next Steps
       ==========
       1. Add a dependency on "@vyuh/sanity-schema-system" in your studio's package.json
       2. Add the import in sanity.config.ts: 
            import { system } from '@vyuh/sanity-schema-system';
       3. Add the "system" feature to your features array
      `,
    );
  }

  const allSchemas = plugins.map((plugin) => plugin.build(allFeatures));
  return flatMap(allSchemas);
}
