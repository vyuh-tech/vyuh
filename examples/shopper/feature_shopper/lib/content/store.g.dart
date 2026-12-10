// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoreAddress _$StoreAddressFromJson(Map<String, dynamic> json) => StoreAddress(
      street: json['street'] as String,
      city: json['city'] as String,
      state: json['state'] as String,
      country: json['country'] as String,
      postalCode: json['postalCode'] as String,
    );

StoreLocation _$StoreLocationFromJson(Map<String, dynamic> json) =>
    StoreLocation(
      type: json['_type'] as String? ?? 'geopoint',
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
    );

StoreContact _$StoreContactFromJson(Map<String, dynamic> json) => StoreContact(
      phone: json['phone'] as String?,
      email: json['email'] as String?,
      website: json['website'] as String?,
    );

StoreHours _$StoreHoursFromJson(Map<String, dynamic> json) => StoreHours(
      day: json['day'] as String,
      open: json['open'] as String?,
      close: json['close'] as String?,
      closed: json['closed'] as bool,
    );

StoreService _$StoreServiceFromJson(Map<String, dynamic> json) => StoreService(
      name: json['name'] as String,
      description: json['description'] as String?,
      available: json['available'] as bool,
    );

Store _$StoreFromJson(Map<String, dynamic> json) => Store(
      name: json['name'] as String,
      slug: json['slug'] as String,
      code: json['code'] as String,
      address: StoreAddress.fromJson(json['address'] as Map<String, dynamic>),
      location: json['location'] == null
          ? null
          : StoreLocation.fromJson(json['location'] as Map<String, dynamic>),
      contact: json['contact'] == null
          ? null
          : StoreContact.fromJson(json['contact'] as Map<String, dynamic>),
      operatingHours: (json['operatingHours'] as List<dynamic>?)
          ?.map((e) => StoreHours.fromJson(e as Map<String, dynamic>))
          .toList(),
      services: (json['services'] as List<dynamic>?)
          ?.map((e) => StoreService.fromJson(e as Map<String, dynamic>))
          .toList(),
      facilities: (json['facilities'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      images: (json['images'] as List<dynamic>?)
          ?.map((e) => ImageReference.fromJson(e as Map<String, dynamic>))
          .toList(),
      status: json['status'] as String,
      layout: typeFromFirstOfListJson(json['layout']),
      modifiers: json['modifiers'] == null
          ? const []
          : ContentItem.modifierList(json['modifiers']),
    );
