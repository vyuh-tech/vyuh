// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'common.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DateRange _$DateRangeFromJson(Map<String, dynamic> json) => DateRange(
      start: DateTime.parse(json['start'] as String),
      end: DateTime.parse(json['end'] as String),
    );

DiscountRule _$DiscountRuleFromJson(Map<String, dynamic> json) => DiscountRule(
      type: json['type'] as String,
      value: (json['value'] as num).toDouble(),
      minPurchase: (json['minPurchase'] as num?)?.toDouble(),
      maxDiscount: (json['maxDiscount'] as num?)?.toDouble(),
    );

SocialMedia _$SocialMediaFromJson(Map<String, dynamic> json) => SocialMedia(
      facebook: json['facebook'] as String?,
      instagram: json['instagram'] as String?,
      twitter: json['twitter'] as String?,
      linkedin: json['linkedin'] as String?,
    );

SEO _$SEOFromJson(Map<String, dynamic> json) => SEO(
      title: json['title'] as String?,
      description: json['description'] as String?,
      keywords: json['keywords'] as String?,
      ogImage: json['ogImage'] as String?,
    );
