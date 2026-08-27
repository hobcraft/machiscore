import 'package:flutter/foundation.dart';

/// AdMob の広告IDをまとめる。
///
/// 本番IDのままシミュレータや実機で広告を出したりタップしたりすると、
/// Googleに無効なトラフィックと判定され、アカウント停止と収益没収の
/// おそれがある。開発中は必ずGoogle提供のテスト用IDを使う。
///
/// アプリIDは区切りが `~`、広告ユニットIDは `/`。取り違えると初期化に失敗する。
class AdConfig {
  const AdConfig._();

  /// 本番の広告を配信してよいか。
  ///
  /// 次の3つが2026-08-24にすべて完了したため、リリースビルドだけ本番にする。
  ///   1. App Store の審査完了・公開（2026-08-14）
  ///   2. AdMob のアカウント承認
  ///   3. AdMob 側でストア情報を紐づけ、アプリ審査が完了（2026-08-24）
  ///
  /// デバッグビルドは意図して true にしない。開発中に誤って実広告を
  /// 表示・タップすると無効なトラフィック扱いになるおそれがあるため。
  /// あわせて ios/Flutter/Release.xcconfig の ADMOB_APP_ID も本番にしてある。
  /// 片方だけ切り替えるとアプリIDと広告ユニットIDが食い違い、読み込みに失敗する。
  static bool get useProductionAds => kReleaseMode;

  /// バナーの広告ユニットID。
  ///
  /// テスト用は Google 公式（developers.google.com/admob/ios/test-ads）の
  /// iOS向けバナー。Android用の `/2934735716` とは別物なので注意。
  static String get bannerUnitId =>
      useProductionAds ? _productionBannerUnitId : testBannerUnitId;

  static const _productionBannerUnitId = 'ca-app-pub-3660525702986796/3242067931';
  static const testBannerUnitId = 'ca-app-pub-3940256099942544/2435281174';

  /// Info.plist の GADApplicationIdentifier に入る値。
  ///
  /// plist はDartから切り替えられないので、実体は xcconfig の ADMOB_APP_ID。
  /// ここでは対応関係を残すためだけに持つ。
  static const productionAppId = 'ca-app-pub-3660525702986796~8286561381';
  static const testAppId = 'ca-app-pub-3940256099942544~1458002511';
}
