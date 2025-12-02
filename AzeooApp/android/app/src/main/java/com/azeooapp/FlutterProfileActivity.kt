package com.azeooapp

import android.content.Context
import android.content.Intent
import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.FlutterEngineCache
import io.flutter.embedding.engine.dart.DartExecutor
import io.flutter.plugin.common.MethodChannel

/**
 * Activity Flutter pour afficher le profil utilisateur AZEOO
 */
class FlutterProfileActivity : FlutterActivity() {

    companion object {
        private const val ENGINE_ID = "azeoo_profile_engine"
        private const val CHANNEL_NAME = "com.azeoo.flutter_sdk/profile"
        const val EXTRA_USER_ID = "user_id"

        /**
         * Créer un Intent pour ouvrir cette Activity avec un userId
         */
        fun createIntent(context: Context, userId: Int): Intent {
            return Intent(context, FlutterProfileActivity::class.java).apply {
                putExtra(EXTRA_USER_ID, userId)
            }
        }
    }

    override fun provideFlutterEngine(context: Context): FlutterEngine? {
        // Récupérer ou créer le moteur Flutter
        var engine = FlutterEngineCache.getInstance().get(ENGINE_ID)

        if (engine == null) {
            // Créer un nouveau moteur Flutter
            engine = FlutterEngine(context)

            // Démarrer l'exécution Dart
            engine.dartExecutor.executeDartEntrypoint(
                DartExecutor.DartEntrypoint.createDefault()
            )

            // Mettre en cache pour réutilisation
            FlutterEngineCache.getInstance().put(ENGINE_ID, engine)
        }

        return engine
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        // Récupérer l'userId depuis l'Intent
        val userId = intent.getIntExtra(EXTRA_USER_ID, 1)

        // Envoyer l'userId au code Flutter via MethodChannel
        flutterEngine?.let { engine ->
            MethodChannel(engine.dartExecutor.binaryMessenger, CHANNEL_NAME)
                .invokeMethod("setUserId", userId)
        }
    }

    override fun onDestroy() {
        // Ne pas détruire le moteur pour permettre la réutilisation
        super.onDestroy()
    }
}
