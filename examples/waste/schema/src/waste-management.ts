import {
  ContentDescriptor,
  ContentSchemaBuilder,
} from '@vyuh/sanity-schema-core';
import { defineField, defineType, SchemaTypeDefinition } from 'sanity';
import { MdDelete as Icon } from 'react-icons/md';

// User Schema
export class WasteUserDescriptor extends ContentDescriptor {
  static schemaName = 'waste.user';

  constructor() {
    super(WasteUserDescriptor.schemaName, {});
  }
}

export class WasteUserSchemaBuilder extends ContentSchemaBuilder {
  schema: SchemaTypeDefinition = defineType({
    name: WasteUserDescriptor.schemaName,
    title: 'User Profile',
    type: 'document',
    icon: Icon,
    fields: [
      defineField({
        name: 'name',
        title: 'Full Name',
        type: 'string',
        validation: Rule => Rule.required()
      }),
      defineField({
        name: 'email',
        title: 'Email',
        type: 'string',
        validation: Rule => Rule.required().email()
      }),
      defineField({
        name: 'address',
        title: 'Address',
        type: 'string',
        validation: Rule => Rule.required()
      }),
      defineField({
        name: 'slug',
        title: 'Slug',
        type: 'slug',
        options: {
          source: 'name',
          maxLength: 96
        },
        validation: Rule => Rule.required()
      }),
      defineField({
        name: 'notificationPreferences',
        title: 'Notification Preferences',
        type: 'object',
        fields: [
          {name: 'email', title: 'Email Notifications', type: 'boolean'},
          {name: 'push', title: 'Push Notifications', type: 'boolean'},
          {name: 'sms', title: 'SMS Notifications', type: 'boolean'}
        ]
      })
    ],
    preview: {
      select: {
        title: 'name',
        subtitle: 'email'
      }
    }
  });

  constructor() {
    super(WasteUserDescriptor.schemaName);
  }

  build(descriptors: ContentDescriptor[]) {
    return this.schema;
  }
}

// Pickup Schema
export class WastePickupDescriptor extends ContentDescriptor {
  static schemaName = 'waste.pickup';

  constructor() {
    super(WastePickupDescriptor.schemaName, {});
  }
}

export class WastePickupSchemaBuilder extends ContentSchemaBuilder {
  schema: SchemaTypeDefinition = defineType({
    name: WastePickupDescriptor.schemaName,
    title: 'Waste Pickup',
    type: 'document',
    icon: Icon,
    fields: [
      defineField({
        name: 'user',
        title: 'User',
        type: 'reference',
        to: [{type: WasteUserDescriptor.schemaName}],
        validation: Rule => Rule.required()
      }),
      defineField({
        name: 'scheduledDate',
        title: 'Scheduled Date',
        type: 'datetime',
        validation: Rule => Rule.required()
      }),
      defineField({
        name: 'wasteType',
        title: 'Waste Type',
        type: 'string',
        options: {
          list: ['general', 'recyclable', 'organic', 'hazardous']
        },
        validation: Rule => Rule.required()
      }),
      defineField({
        name: 'status',
        title: 'Status',
        type: 'string',
        options: {
          list: ['scheduled', 'in-progress', 'completed', 'cancelled']
        },
        validation: Rule => Rule.required()
      }),
      defineField({
        name: 'notes',
        title: 'Special Instructions',
        type: 'text'
      })
    ],
    preview: {
      select: {
        title: 'wasteType',
        subtitle: 'scheduledDate'
      }
    }
  });

  constructor() {
    super(WastePickupDescriptor.schemaName);
  }

  build(descriptors: ContentDescriptor[]) {
    return this.schema;
  }
}

// Bin Schema
export class WasteBinDescriptor extends ContentDescriptor {
  static schemaName = 'waste.bin';

  constructor() {
    super(WasteBinDescriptor.schemaName, {});
  }
}

export class WasteBinSchemaBuilder extends ContentSchemaBuilder {
  schema: SchemaTypeDefinition = defineType({
    name: WasteBinDescriptor.schemaName,
    title: 'Waste Bin',
    type: 'document',
    icon: Icon,
    fields: [
      defineField({
        name: 'binId',
        title: 'Bin ID',
        type: 'string',
        validation: Rule => Rule.required()
      }),
      defineField({
        name: 'location',
        title: 'Location',
        type: 'geopoint',
        validation: Rule => Rule.required()
      }),
      defineField({
        name: 'binType',
        title: 'Bin Type',
        type: 'string',
        options: {
          list: ['general', 'recyclable', 'organic', 'hazardous']
        },
        validation: Rule => Rule.required()
      }),
      defineField({
        name: 'capacity',
        title: 'Capacity (Liters)',
        type: 'number',
        validation: Rule => Rule.min(0)
      }),
      defineField({
        name: 'currentFillLevel',
        title: 'Current Fill Level (%)',
        type: 'number',
        validation: Rule => Rule.min(0).max(100)
      }),
      defineField({
        name: 'lastEmptied',
        title: 'Last Emptied',
        type: 'datetime'
      })
    ],
    preview: {
      select: {
        title: 'binId',
        subtitle: 'binType'
      }
    }
  });

  constructor() {
    super(WasteBinDescriptor.schemaName);
  }

  build(descriptors: ContentDescriptor[]) {
    return this.schema;
  }
}
