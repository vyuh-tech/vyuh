import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart'
    hide Category;

import '../content/brand.dart';
import '../content/category.dart';
import '../content/collection.dart';
import '../content/product.dart';
import '../content/store.dart';

/// API client for the shopper feature
class ShopperApi {
  final ContentProvider _provider;

  ShopperApi(this._provider);

  // Brand APIs
  Future<List<Brand>?> getBrands() async {
    final query = '''*[_type == "${Brand.schemaName}"] {
      _id,
      name,
      "slug": slug.current,
      description,
      "logo": logo.asset->,
      website,
      socialMedia,
      isFeatured,
    } | order(name asc)''';

    return _provider.fetchMultiple(query, fromJson: Brand.fromJson);
  }

  Future<Brand?> getBrand(String slug) async {
    final query =
        '''*[_type == "${Brand.schemaName}" && slug.current == "$slug"][0] {
      _id,
      name,
      "slug": slug.current,
      description,
      "logo": logo.asset->,
      website,
      socialMedia,
      isFeatured,
    }''';

    return _provider.fetchSingle(query, fromJson: Brand.fromJson);
  }

  Future<List<Brand>?> getFeaturedBrands() async {
    final query = '''*[_type == "${Brand.schemaName}" && isFeatured == true] {
      _id,
      name,
      "slug": slug.current,
      description,
      "logo": logo.asset->,
      website,
      socialMedia,
      isFeatured,
    } | order(name asc)''';

    return _provider.fetchMultiple(query, fromJson: Brand.fromJson);
  }

  // Category APIs
  Future<List<Category>?> getCategories() async {
    final query = '''*[_type == "${Category.schemaName}"] {
      _id,
      name,
      "slug": slug.current,
      description,
      "parent": parent->{
        _id,
        name,
        "slug": slug.current
      },
      "image": image.asset->,
      "icon": icon.asset->,
      isFeatured,
      seo
    } | order(name asc)''';

    return _provider.fetchMultiple(query, fromJson: Category.fromJson);
  }

  Future<Category?> getCategory(String slug) async {
    final query =
        '''*[_type == "${Category.schemaName}" && slug.current == "$slug"][0] {
      _id,
      name,
      "slug": slug.current,
      description,
      "parent": parent->{
        _id,
        name,
        "slug": slug.current
      },
      "image": image.asset->,
      "icon": icon.asset->,
      isFeatured,
      seo
    }''';

    return _provider.fetchSingle(query, fromJson: Category.fromJson);
  }

  Future<List<Category>?> getFeaturedCategories() async {
    final query =
        '''*[_type == "${Category.schemaName}" && isFeatured == true] {
      _id,
      name,
      "slug": slug.current,
      description,
      "parent": parent->{
        _id,
        name,
        "slug": slug.current
      },
      "image": image.asset->,
      "icon": icon.asset->,
      isFeatured,
      seo
    } | order(name asc)''';

    return _provider.fetchMultiple(query, fromJson: Category.fromJson);
  }

  // Collection APIs
  Future<List<Collection>?> getCollections() async {
    final query = '''*[_type == "${Collection.schemaName}"] {
      _id,
      name,
      "slug": slug.current,
      description,
      dateRange,
      "images": images[].asset->,
      "featuredProducts": featuredProducts[]->{
        _id,
        name,
        "slug": slug.current,
        "images": images[].asset->
      },
      discountRules,
      targetAudience
    } | order(name asc)''';

    return _provider.fetchMultiple(query, fromJson: Collection.fromJson);
  }

  Future<Collection?> getCollection(String slug) async {
    final query =
        '''*[_type == "${Collection.schemaName}" && slug.current == "$slug"][0] {
      _id,
      name,
      "slug": slug.current,
      description,
      dateRange,
      "images": images[].asset->,
      "featuredProducts": featuredProducts[]->{
        _id,
        name,
        "slug": slug.current,
        "images": images[].asset->
      },
      discountRules,
      targetAudience
    }''';

    return _provider.fetchSingle(query, fromJson: Collection.fromJson);
  }

  Future<List<Collection>?> getActiveCollections() async {
    final now = DateTime.now().toIso8601String();
    final query = '''*[
      _type == "${Collection.schemaName}" && 
      dateRange.start <= "$now" && 
      dateRange.end >= "$now"
    ] {
      _id,
      name,
      "slug": slug.current,
      description,
      dateRange,
      "images": images[].asset->,
      "featuredProducts": featuredProducts[]->{
        _id,
        name,
        "slug": slug.current,
        "images": images[].asset->
      },
      discountRules,
      targetAudience
    } | order(dateRange.start asc)''';

    return _provider.fetchMultiple(query, fromJson: Collection.fromJson);
  }

  // Product APIs
  Future<List<Product>?> getProducts() async {
    final query = '''*[_type == "${Product.schemaName}"] {
      _id,
      name,
      "slug": slug.current,
      description,
      "images": images[].asset->,
      price,
      "brand": brand->{
        _id,
        name,
        "slug": slug.current,
        "logo": logo.asset->
      },
      "categories": categories[]->{
        _id,
        name,
        "slug": slug.current
      },
      variants,
      specifications,
      isFeatured,
      seo
    } | order(name asc)''';

    return _provider.fetchMultiple(query, fromJson: Product.fromJson);
  }

  Future<Product?> getProduct(String slug) async {
    final query =
        '''*[_type == "${Product.schemaName}" && slug.current == "$slug"][0] {
      _id,
      name,
      "slug": slug.current,
      description,
      "images": images[].asset->,
      price,
      highlights,
      details,
      materials,
      "brand": brand->{
        _id,
        name,
        "slug": slug.current,
        "logo": logo.asset->
      },
      "categories": categories[]->{
        _id,
        name,
        "slug": slug.current
      },
      variants,
      specifications,
      inventory,
      shipping,
      seo,
      "relatedContent": {
        "relatedProducts": relatedProducts[]->slug.current,
        "collections": collections[]->slug.current
      }
    }''';

    return _provider.fetchSingle(query, fromJson: Product.fromJson);
  }

  Future<List<Product>?> getFeaturedProducts() async {
    final query = '''*[_type == "${Product.schemaName}" && isFeatured == true] {
      _id,
      name,
      "slug": slug.current,
      description,
      "images": images[].asset->,
      price,
      "brand": brand->{
        _id,
        name,
        "slug": slug.current,
        "logo": logo.asset->
      },
      "categories": categories[]->{
        _id,
        name,
        "slug": slug.current
      },
      variants,
      specifications,
      isFeatured,
      seo
    } | order(name asc)''';

    return _provider.fetchMultiple(query, fromJson: Product.fromJson);
  }

  Future<List<Product>?> getProductsByCategory(String categorySlug) async {
    final query = '''*[
      _type == "${Product.schemaName}" && 
      "$categorySlug" in categories[]->slug.current
    ] {
      _id,
      name,
      "slug": slug.current,
      description,
      "images": images[].asset->,
      price,
      "brand": brand->{
        _id,
        name,
        "slug": slug.current,
        "logo": logo.asset->
      },
      "categories": categories[]->{
        _id,
        name,
        "slug": slug.current
      },
      variants,
      specifications,
      isFeatured,
      seo
    } | order(name asc)''';

    return _provider.fetchMultiple(query, fromJson: Product.fromJson);
  }

  Future<List<Product>?> getProductsByBrand(String brandSlug) async {
    final query = '''*[
      _type == "${Product.schemaName}" && 
      brand->slug.current == "$brandSlug"
    ] {
      _id,
      name,
      "slug": slug.current,
      description,
      "images": images[].asset->,
      price,
      "brand": brand->{
        _id,
        name,
        "slug": slug.current,
        "logo": logo.asset->
      },
      "categories": categories[]->{
        _id,
        name,
        "slug": slug.current
      },
      variants,
      specifications,
      isFeatured,
      seo
    } | order(name asc)''';

    return _provider.fetchMultiple(query, fromJson: Product.fromJson);
  }

  /// Returns a list of all stores
  Future<List<Store>?> getStores() async {
    final query = '''
      *[_type == "${Store.schemaName}"] | order(title asc) {
        ...,
        "slug": slug.current,
        "logo": logo.asset->,
        "coverImage": coverImage.asset->,
        "address": address{
          ...,
          "location": location{
            ...,
            "geopoint": geopoint{
              lat,
              lng
            }
          }
        },
        "products": products[]->{
          ...,
          "slug": slug.current,
          "image": image.asset->
        }
      }
    ''';

    try {
      return _provider.fetchMultiple(query, fromJson: Store.fromJson);
    } catch (e) {
      vyuh.log.error('Failed to fetch stores', error: e);
      rethrow;
    }
  }

  /// Returns a store by its slug
  Future<Store?> getStore(String slug) async {
    final query = '''
      *[_type == "${Store.schemaName}" && slug.current == "$slug"][0] {
        ...,
        "slug": slug.current,
        "logo": logo.asset->,
        "coverImage": coverImage.asset->,
        "address": address{
          ...,
          "location": location{
            ...,
            "geopoint": geopoint{
              lat,
              lng
            }
          }
        },
        "products": products[]->{
          ...,
          "slug": slug.current,
          "image": image.asset->
        }
      }
    ''';

    try {
      return _provider.fetchSingle(query, fromJson: Store.fromJson);
    } catch (e) {
      vyuh.log.error('Failed to fetch store: $slug', error: e);
      rethrow;
    }
  }
}
