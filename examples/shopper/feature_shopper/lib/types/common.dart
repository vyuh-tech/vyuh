import 'package:json_annotation/json_annotation.dart';

part 'common.g.dart';

@JsonSerializable()
final class DateRange {
  final DateTime start;
  final DateTime end;

  DateRange({
    required this.start,
    required this.end,
  });

  factory DateRange.fromJson(Map<String, dynamic> json) =>
      _$DateRangeFromJson(json);
}

@JsonSerializable()
final class DiscountRule {
  final String type;
  final double value;
  final double? minPurchase;
  final double? maxDiscount;

  DiscountRule({
    required this.type,
    required this.value,
    this.minPurchase,
    this.maxDiscount,
  });

  factory DiscountRule.fromJson(Map<String, dynamic> json) =>
      _$DiscountRuleFromJson(json);
}

@JsonSerializable()
final class SocialMedia {
  final String? facebook;
  final String? instagram;
  final String? twitter;
  final String? linkedin;

  SocialMedia({
    this.facebook,
    this.instagram,
    this.twitter,
    this.linkedin,
  });

  factory SocialMedia.fromJson(Map<String, dynamic> json) =>
      _$SocialMediaFromJson(json);
}

@JsonSerializable()
final class SEO {
  final String? title;
  final String? description;
  final String? keywords;
  final String? ogImage;

  SEO({
    this.title,
    this.description,
    this.keywords,
    this.ogImage,
  });

  factory SEO.fromJson(Map<String, dynamic> json) => _$SEOFromJson(json);
}
