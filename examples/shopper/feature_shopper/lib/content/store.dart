import 'package:json_annotation/json_annotation.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';
import '../layouts/store_layout.dart';

part 'store.g.dart';

@JsonSerializable()
final class StoreAddress {
  final String street;
  final String city;
  final String state;
  final String country;
  final String postalCode;

  StoreAddress({
    required this.street,
    required this.city,
    required this.state,
    required this.country,
    required this.postalCode,
  });

  factory StoreAddress.fromJson(Map<String, dynamic> json) =>
      _$StoreAddressFromJson(json);
}

@JsonSerializable()
final class StoreLocation {
  @JsonKey(name: '_type')
  final String type;
  final double lat;
  final double lng;

  StoreLocation({
    this.type = 'geopoint',
    required this.lat,
    required this.lng,
  });

  factory StoreLocation.fromJson(Map<String, dynamic> json) =>
      _$StoreLocationFromJson(json);
}

@JsonSerializable()
final class StoreContact {
  final String? phone;
  final String? email;
  final String? website;

  StoreContact({
    this.phone,
    this.email,
    this.website,
  });

  factory StoreContact.fromJson(Map<String, dynamic> json) =>
      _$StoreContactFromJson(json);
}

@JsonSerializable()
final class StoreHours {
  final String day;
  final String? open;
  final String? close;
  final bool closed;

  StoreHours({
    required this.day,
    this.open,
    this.close,
    required this.closed,
  });

  factory StoreHours.fromJson(Map<String, dynamic> json) =>
      _$StoreHoursFromJson(json);
}

@JsonSerializable()
final class StoreService {
  final String name;
  final String? description;
  final bool available;

  StoreService({
    required this.name,
    this.description,
    required this.available,
  });

  factory StoreService.fromJson(Map<String, dynamic> json) =>
      _$StoreServiceFromJson(json);
}

@JsonSerializable()
final class Store extends ContentItem {
  static const schemaName = 'shopper.store';

  static final typeDescriptor = TypeDescriptor<Store>(
    schemaType: schemaName,
    title: 'Store',
    fromJson: Store.fromJson,
  );

  static final contentBuilder = ContentBuilder<Store>(
    content: typeDescriptor,
    defaultLayout: StoreLayout(),
    defaultLayoutDescriptor: StoreLayout.typeDescriptor,
  );

  final String name;
  final String slug;
  final String code;
  final StoreAddress address;
  final StoreLocation? location;
  final StoreContact? contact;
  final List<StoreHours>? operatingHours;
  final List<StoreService>? services;
  final List<String>? facilities;
  final List<ImageReference>? images;
  final String status;

  Store({
    required this.name,
    required this.slug,
    required this.code,
    required this.address,
    this.location,
    this.contact,
    this.operatingHours,
    this.services,
    this.facilities,
    this.images,
    required this.status,
    super.layout,
    super.modifiers = const [],
  }) : super(schemaType: schemaName);

  factory Store.fromJson(Map<String, dynamic> json) => _$StoreFromJson(json);
}
