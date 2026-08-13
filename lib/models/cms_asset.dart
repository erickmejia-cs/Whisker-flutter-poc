/// A Contentstack asset (file field), e.g. a device icon or a pet photo.
class CmsAsset {
  final String uid;
  final String url;
  final String title;

  const CmsAsset({required this.uid, required this.url, required this.title});

  factory CmsAsset.fromJson(Map<String, dynamic> json) {
    return CmsAsset(
      uid: json['uid'] as String,
      url: json['url'] as String,
      title: json['title'] as String? ?? '',
    );
  }

  static CmsAsset? fromJsonOrNull(dynamic json) {
    if (json is Map<String, dynamic>) return CmsAsset.fromJson(json);
    return null;
  }

  /// Contentstack's Image Delivery API accepts resize query params directly
  /// on the asset URL, so we request an appropriately sized image instead of
  /// shipping the full-resolution original.
  String deliveryUrl({int? width, int? height}) {
    final params = <String, String>{
      if (width != null) 'width': '$width',
      if (height != null) 'height': '$height',
    };
    if (params.isEmpty) return url;
    final query = params.entries.map((e) => '${e.key}=${e.value}').join('&');
    return '$url?$query';
  }
}
