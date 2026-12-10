import { region } from './documents/region';
import {
  buttonCardLayout,
  CardDescriptor,
  CardSchemaBuilder,
  defaultCardLayout,
} from './objects/card';
import {
  carouselLayoutConfiguration,
  gridLayoutConfiguration,
  GroupDescriptor,
  GroupSchemaBuilder,
  listLayoutConfiguration,
} from './objects/group';
import {
  PortableTextDescriptor,
  PortableTextSchemaBuilder,
} from './objects/portable-text';
import { defineField, defineType } from 'sanity';
import { empty } from './objects/empty';
import {
  ConditionalDescriptor,
  ConditionalSchemaBuilder,
} from './objects/conditional';
import { navigation } from './actions/navigation';
import { tabLayoutConfiguration } from './documents/route/tab-layout';
import {
  BuiltContentSchemaBuilder,
  DefaultFieldsModifier,
  defaultLayoutConfiguration,
  FeatureDescriptor,
} from '@vyuh/sanity-schema-core';
import { boolean } from './conditions/boolean';
import {
  ConditionalRouteDescriptor,
  ConditionalRouteSchemaBuilder,
} from './documents/conditional-route';
import { BsLightningFill as ActionIcon } from 'react-icons/bs';
import { javascript } from './actions/javascript';
import { DividerContentBuilder, DividerDescriptor } from './objects/divider';
import {
  AccordionDescriptor,
  AccordionSchemaBuilder,
} from './objects/accordion';
import { RouteDescriptor, RouteSchemaBuilder } from './documents/route';
import { dialogType, pageType } from './documents/route/route-types';
import { conditionalAction } from './actions/conditionalAction';
import { defaultRouteLayout } from './documents/route/default-layout';
import {
  APIContentDescriptor,
  APIContentSchemaBuilder,
} from './objects/api-content';
import { jsonPath } from './api-configs/jsonPath';
import { singleItemLayout } from './documents/route/single-item-layout';
import { ConditionalLayoutModifier } from './modifiers/conditional-layout';
import { routeRefresh } from './actions/routeRefresh';
import { featureFlag } from './conditions/feature-flag';
import { restartAction } from './actions/restart';
import { toggleThemeAction } from './actions/toggleTheme';
import { screenSize } from './conditions/screen-size';
import { themeMode } from './conditions/theme-mode';
import { platform } from './conditions/platform';
import { userAuthenticated } from './conditions/user-authenticated';
import { openUrl } from './actions/openUrl';
import { navigateBack } from './actions/navigateBack';
import { hideSnackBar, showSnackBar } from './actions/snackBar';
import { openInDialog } from './actions/open-in-dialog';
import { drawerAction } from './actions/drawer';
import { alertAction } from './actions/alert';
import { delayAction } from './actions/delay';
import { VideoDescriptor, VideoContentBuilder } from './objects/video-player';
import {
  DocumentViewDescriptor,
  DocumentViewSchemaBuilder,
} from './objects/document-view/document-view';
import {
  DocumentSectionDescriptor,
  DocumentSectionSchemaBuilder,
} from './objects/document-view/document-section';
import {
  DocumentListDescriptor,
  DocumentListSchemaBuilder,
} from './objects/document-view/document-list-view';
import { defaultListLayout } from './objects/document-view/default-list-layout';
import { themeModifier } from './content-modifiers/theme';
import {
  CategoryDescriptor,
  CategorySchemaBuilder,
} from './documents/category';
import {
  documentDefaultLayout,
  DocumentDescriptor,
  DocumentSchemaBuilder,
} from './documents/document';

const baseItems = [
  { type: CardDescriptor.schemaType },
  { type: GroupDescriptor.schemaType },
  { type: ConditionalDescriptor.schemaType },
  { type: DividerDescriptor.schemaType },
  { type: APIContentDescriptor.schemaType },
  { type: VideoDescriptor.schemaType },
];

const defaultContentItems = [
  ...baseItems,
  { type: PortableTextDescriptor.schemaType },
  { type: AccordionDescriptor.schemaType },
];

export const system = new FeatureDescriptor({
  name: 'system',
  title: 'System',
  description: 'Core System feature of the framework',
  contents: [
    new RouteDescriptor({
      regionItems: [
        ...defaultContentItems,
        { type: DocumentViewDescriptor.schemaType },
        { type: DocumentListDescriptor.schemaType },
      ],
      routeTypes: [pageType, dialogType],
      layouts: [defaultRouteLayout, tabLayoutConfiguration, singleItemLayout],
    }),
    new CategoryDescriptor({
      layouts: [defaultRouteLayout, tabLayoutConfiguration, singleItemLayout],
    }),
    new DocumentDescriptor({
      items: [...defaultContentItems],
      layouts: [documentDefaultLayout],
    }),
    new CardDescriptor({
      layouts: [
        defaultCardLayout,
        defineType({
          name: `${CardDescriptor.schemaType}.layout.listItem`,
          title: 'List Item',
          type: 'object',
          fields: [
            defineField({
              name: 'title',
              title: 'Title',
              type: 'string',
              readOnly: true,
              initialValue: 'List Item',
            }),
          ],
        }) as any,
        buttonCardLayout,
      ],
    }),
    new ConditionalDescriptor({
      items: defaultContentItems,
      layouts: [
        defaultLayoutConfiguration(
          `${ConditionalDescriptor.schemaType}.layout.default`,
        ),
      ],
    }),
    new ConditionalRouteDescriptor({
      layouts: [
        defaultLayoutConfiguration(
          `${ConditionalRouteDescriptor.schemaType}.layout.default`,
        ),
      ],
    }),
    new GroupDescriptor({
      items: defaultContentItems,
      layouts: [
        defaultLayoutConfiguration(
          `${GroupDescriptor.schemaType}.layout.default`,
        ),
        carouselLayoutConfiguration,
        gridLayoutConfiguration,
        listLayoutConfiguration,
      ],
    }),
    new PortableTextDescriptor({
      blocks: baseItems,
      annotations: [
        defineType({
          name: 'invokeAction',
          title: 'Invoke Action',
          type: 'object',
          icon: ActionIcon,
          fields: [
            defineField({
              name: 'action',
              title: 'Action',
              type: 'vyuh.action',
            }),
          ],
        }),
      ],
      layouts: [
        defaultLayoutConfiguration(
          `${PortableTextDescriptor.schemaType}.layout.default`,
        ),
      ],
    }),
    new DividerDescriptor({
      layouts: [
        defaultLayoutConfiguration(
          `${DividerDescriptor.schemaType}.layout.default`,
        ),
      ],
    }),
    new AccordionDescriptor({
      items: [...baseItems, { type: PortableTextDescriptor.schemaType }],
      layouts: [
        defaultLayoutConfiguration(
          `${AccordionDescriptor.schemaType}.layout.default`,
        ),
      ],
    }),
    new APIContentDescriptor({
      configurations: [jsonPath],
    }),
    new DocumentViewDescriptor({
      documentTypes: [{ type: 'vyuh.document' }],
      items: [
        ...defaultContentItems,
        { type: DocumentSectionDescriptor.schemaType },
      ],
      layouts: [
        defaultLayoutConfiguration(
          `${DocumentViewDescriptor.schemaType}.layout.default`,
        ),
      ],
    }),
    new DocumentListDescriptor({
      layouts: [defaultListLayout],
    }),
  ],

  contentSchemaBuilders: [
    new RouteSchemaBuilder(),
    new ConditionalRouteSchemaBuilder(),
    new BuiltContentSchemaBuilder(region),
    new CategorySchemaBuilder(),
    new DocumentSchemaBuilder(),
    new CardSchemaBuilder(),
    new GroupSchemaBuilder(),
    new PortableTextSchemaBuilder(),
    new ConditionalSchemaBuilder(),
    new VideoContentBuilder(),
    new BuiltContentSchemaBuilder(empty),
    new DividerContentBuilder(),
    new AccordionSchemaBuilder(),
    new APIContentSchemaBuilder(),
    new DocumentViewSchemaBuilder(),
    new DocumentSectionSchemaBuilder(),
    new DocumentListSchemaBuilder(),
  ],
  contentSchemaModifiers: [
    new DefaultFieldsModifier({
      excludedSchemaTypes: [{ type: region.name }],
    }),
    new ConditionalLayoutModifier(),
  ],
  contentModifiers: [themeModifier],
  actions: [
    navigation,
    navigateBack,
    openInDialog,
    openUrl,
    toggleThemeAction,
    routeRefresh,
    javascript,
    restartAction,
    showSnackBar,
    hideSnackBar,
    drawerAction,
    conditionalAction,
    alertAction,
    delayAction,
  ],
  conditions: [
    boolean,
    themeMode,
    featureFlag,
    screenSize,
    platform,
    userAuthenticated,
  ],
});
