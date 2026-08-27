import 'package:flutter/foundation.dart';
import 'package:machiscore/ads/ad_config.dart';

void main() {
  // --dart-define=flutter.inspector.structuredErrors=... のような外部指定は無い。
  // kReleaseMode はビルドモードに応じてコンパイル時に決まる定数。
  print('kReleaseMode=$kReleaseMode useProductionAds=${AdConfig.useProductionAds} bannerUnitId=${AdConfig.bannerUnitId}');
}
