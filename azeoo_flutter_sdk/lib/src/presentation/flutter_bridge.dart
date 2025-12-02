import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../azeoo_flutter_sdk.dart';

/// Bridge pour la communication entre le code natif et Flutter
class FlutterBridge {
  static const MethodChannel _channel = MethodChannel('com.azeoo.flutter_sdk/profile');
  static int _currentUserId = 1;
  static final ValueNotifier<int> userIdNotifier = ValueNotifier<int>(1);

  /// Initialise le bridge et écoute les appels depuis le code natif
  static Future<void> initialize() async {
    _channel.setMethodCallHandler(_handleMethodCall);
  }

  /// Gère les appels de méthode depuis le code natif
  static Future<dynamic> _handleMethodCall(MethodCall call) async {
    switch (call.method) {
      case 'setUserId':
        final userId = call.arguments as int;
        _currentUserId = userId;
        userIdNotifier.value = userId;
        debugPrint('FlutterBridge: userId changed to $userId');
        return true;
      default:
        throw PlatformException(
          code: 'UNIMPLEMENTED',
          message: 'Method ${call.method} not implemented',
        );
    }
  }

  /// Récupère l'userId actuel
  static int get currentUserId => _currentUserId;
}

/// Widget qui s'adapte dynamiquement aux changements d'userId
class AdaptiveProfileWidget extends StatelessWidget {
  const AdaptiveProfileWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: FlutterBridge.userIdNotifier,
      builder: (context, userId, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            primaryColor: const Color(0xFFFF9500),
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFFFF9500),
            ),
            useMaterial3: true,
          ),
          home: AzeooSDK.showProfile(userId: userId),
        );
      },
    );
  }
}
