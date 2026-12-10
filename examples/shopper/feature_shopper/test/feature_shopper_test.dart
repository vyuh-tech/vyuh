import 'package:feature_shopper/content/product.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'a local Studio product keeps category, price and variant inventory',
    () {
      final product = Product.fromJson({
        '_type': Product.schemaName,
        'name': 'Sample Storage Box',
        'slug': 'sample-storage-box',
        'category': {'_id': 'storage', 'name': 'Storage', 'slug': 'storage'},
        'pricing': {'price': 12, 'salePrice': 10.5},
        'inventory': {'inStock': true, 'quantity': 3},
        'shipping': {'freeShipping': true},
        'images': [],
        'variants': [
          {
            'name': 'Size',
            'value': 'Small',
            'inventory': {'inStock': false, 'quantity': 0},
          },
        ],
      });

      expect(product.schemaType, 'shopper.product');
      expect(product.category?.name, 'Storage');
      expect(product.pricing.price, 12.0);
      expect(product.pricing.salePrice, 10.5);
      expect(product.inventory.quantity, 3);
      expect(product.shipping.freeShipping, isTrue);
      expect(product.variants!.single.inventory!.inStock, isFalse);
    },
  );
}
