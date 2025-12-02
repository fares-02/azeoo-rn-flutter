package com.azeooapp

import com.facebook.react.bridge.ReactApplicationContext
import com.facebook.react.bridge.ReactContextBaseJavaModule
import com.facebook.react.bridge.ReactMethod
import com.facebook.react.bridge.Promise

/**
 * Module React Native pour lancer l'Activity Flutter
 */
class FlutterLauncherModule(reactContext: ReactApplicationContext) :
    ReactContextBaseJavaModule(reactContext) {

    override fun getName(): String = "FlutterLauncher"

    /**
     * Ouvre l'Activity Flutter avec le profil de l'utilisateur
     */
    @ReactMethod
    fun openProfile(userId: Int, promise: Promise) {
        try {
            val activity = reactApplicationContext.currentActivity

            if (activity == null) {
                promise.reject("NO_ACTIVITY", "No current activity available")
                return
            }

            // Créer l'Intent pour ouvrir FlutterProfileActivity
            val intent = FlutterProfileActivity.createIntent(activity, userId)

            // Lancer l'Activity
            activity.startActivity(intent)

            promise.resolve(true)
        } catch (e: Exception) {
            promise.reject("LAUNCH_ERROR", "Failed to launch Flutter profile: ${e.message}", e)
        }
    }
}
