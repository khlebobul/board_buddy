package com.khlebobul.board_buddy

import android.os.Build
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity: FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "board_buddy/device_info"
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "getInfo" -> result.success(mapOf(
                    "osName" to "Android",
                    "osVersion" to Build.VERSION.RELEASE,
                    "model" to Build.MODEL
                ))
                else -> result.notImplemented()
            }
        }
    }
}
