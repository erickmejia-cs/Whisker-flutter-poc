import 'cms_asset.dart';

class Device {
  final String uid;
  final String title;
  final CmsAsset? icon;
  final int sortOrder;

  const Device({
    required this.uid,
    required this.title,
    required this.icon,
    required this.sortOrder,
  });

  factory Device.fromJson(Map<String, dynamic> json) {
    return Device(
      uid: json['uid'] as String,
      title: json['title'] as String,
      icon: CmsAsset.fromJsonOrNull(json['icon']),
      sortOrder: (json['sort_order'] as num?)?.toInt() ?? 0,
    );
  }
}
