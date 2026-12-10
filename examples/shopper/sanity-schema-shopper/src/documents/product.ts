import { defineField, defineType } from 'sanity';
import { BiPackage as Icon } from 'react-icons/bi';

export const product = defineType({
  name: 'shopper.product',
  title: 'Product',
  type: 'document',
  icon: Icon,
  fields: [
    defineField({
      name: 'name',
      title: 'Product Name',
      type: 'string',
      description: 'The main display name of the product',
      validation: (Rule) => Rule.required(),
    }),
    defineField({
      name: 'slug',
      title: 'URL Slug',
      type: 'slug',
      description: 'Unique URL-friendly identifier for the product',
      options: {
        source: 'name',
        maxLength: 96,
      },
      validation: (Rule) => Rule.required(),
    }),
    defineField({
      name: 'seo',
      title: 'SEO Settings',
      description: 'Search engine optimization details for better visibility',
      type: 'object',
      fields: [
        defineField({
          name: 'title',
          type: 'string',
          title: 'SEO Title',
          description: 'Override the default page title for search engines',
        }),
        defineField({
          name: 'description',
          type: 'text',
          title: 'Meta Description',
          description:
            'Brief description for search engine results (max 160 characters)',
          validation: (Rule) => Rule.max(160),
        }),
        defineField({
          name: 'keywords',
          type: 'array',
          of: [{ type: 'string' }],
          title: 'Keywords',
          description: 'Search keywords to help with product discovery',
        }),
      ],
    }),
    defineField({
      name: 'pricing',
      title: 'Pricing Information',
      description:
        'Product pricing details including regular, sale, and comparison prices',
      type: 'object',
      fields: [
        defineField({
          name: 'price',
          type: 'number',
          title: 'Regular Price',
          description: 'The standard selling price of the product',
          validation: (Rule) => Rule.required().min(0),
        }),
        defineField({
          name: 'salePrice',
          type: 'number',
          title: 'Sale Price',
          description: 'Special discounted price (if applicable)',
          validation: (Rule) => Rule.min(0),
        }),
        defineField({
          name: 'compareAtPrice',
          type: 'number',
          title: 'Compare At Price',
          description: 'Original or MSRP price for comparison',
          validation: (Rule) => Rule.min(0),
        }),
      ],
    }),
    defineField({
      name: 'description',
      title: 'Main Description',
      type: 'vyuh.portableText',
      description: 'Full product description with rich text formatting',
    }),
    defineField({
      name: 'highlights',
      title: 'Product Highlights',
      type: 'array',
      description: 'Key features and selling points',
      of: [{ type: 'string' }],
    }),
    defineField({
      name: 'details',
      title: 'Product Details',
      type: 'vyuh.portableText',
      description: 'Technical specifications and detailed information',
    }),
    defineField({
      name: 'materials',
      title: 'Materials & Care',
      type: 'vyuh.portableText',
      description: 'Material composition and care instructions',
    }),
    defineField({
      name: 'brand',
      title: 'Brand',
      type: 'reference',
      weak: true,
      to: [{ type: 'shopper.brand' }],
    }),
    defineField({
      name: 'category',
      title: 'Category',
      type: 'reference',
      weak: true,
      to: [{ type: 'shopper.category' }],
    }),
    defineField({
      name: 'images',
      title: 'Product Images',
      type: 'array',
      of: [
        {
          type: 'image',
          options: {
            hotspot: true,
          },
        },
      ],
    }),
    defineField({
      name: 'variants',
      title: 'Product Variants',
      description: 'Different versions of the product (size, color, etc.)',
      type: 'array',
      of: [
        {
          type: 'object',
          fields: [
            defineField({
              name: 'name',
              type: 'string',
              title: 'Variant Name',
              description: 'Descriptive name for this variant',
              validation: (Rule) => Rule.required(),
            }),
            {
              name: 'sku',
              type: 'string',
              title: 'SKU',
              validation: (Rule) => Rule.required(),
            },
            { name: 'color', type: 'string', title: 'Color' },
            { name: 'size', type: 'string', title: 'Size' },
            { name: 'stock', type: 'number', title: 'Stock Level' },
            {
              name: 'images',
              type: 'array',
              of: [{ type: 'image' }],
              title: 'Variant Images',
            },
            {
              name: 'price',
              type: 'number',
              title: 'Variant Price',
              validation: (Rule) => Rule.min(0),
            },
          ],
        },
      ],
    }),
    defineField({
      name: 'inventory',
      title: 'Inventory Management',
      description: 'Stock and inventory tracking information',
      type: 'object',
      fields: [
        defineField({
          name: 'sku',
          type: 'string',
          title: 'Master SKU',
          description: 'Unique stock keeping unit identifier',
          validation: (Rule) => Rule.required(),
        }),
        { name: 'barcode', type: 'string', title: 'Barcode/UPC' },
        { name: 'stockLevel', type: 'number', title: 'Stock Level' },
        {
          name: 'lowStockThreshold',
          type: 'number',
          title: 'Low Stock Threshold',
        },
        { name: 'trackInventory', type: 'boolean', title: 'Track Inventory' },
      ],
    }),
    defineField({
      name: 'shipping',
      title: 'Shipping Details',
      description: 'Product dimensions and shipping information',
      type: 'object',
      fields: [
        defineField({
          name: 'weight',
          type: 'number',
          title: 'Weight (kg)',
          description: 'Product weight in kilograms',
        }),
        { name: 'height', type: 'number', title: 'Height (cm)' },
        { name: 'width', type: 'number', title: 'Width (cm)' },
        { name: 'length', type: 'number', title: 'Length (cm)' },
        { name: 'freeShipping', type: 'boolean', title: 'Free Shipping' },
        { name: 'shippingClass', type: 'string', title: 'Shipping Class' },
      ],
    }),
    defineField({
      name: 'relatedContent',
      title: 'Related Content',
      description: 'Associated products and collections',
      type: 'object',
      fields: [
        defineField({
          name: 'relatedProducts',
          title: 'Related Products',
          type: 'array',
          description: 'Other products that complement this one',
          of: [{ type: 'reference', to: [{ type: 'shopper.product' }] }],
        }),
        defineField({
          name: 'collections',
          title: 'Collections',
          type: 'array',
          description: 'Product collections this item belongs to',
          of: [{ type: 'reference', to: [{ type: 'shopper.collection' }] }],
        }),
      ],
    }),
  ],
  preview: {
    select: {
      title: 'name',
      subtitle: 'brand.name',
      media: 'images.0',
      price: 'pricing.price',
    },
    prepare({ title, subtitle, media, price }) {
      return {
        title,
        subtitle: subtitle ? `${subtitle} - $${price}` : `$${price}`,
        media,
      };
    },
  },
});
