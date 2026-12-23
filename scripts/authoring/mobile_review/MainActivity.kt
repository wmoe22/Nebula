package com.jlptn5my.jlpt_n5_mobile

import android.app.Activity
import android.content.Intent
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private var pending: MethodChannel.Result? = null
    private var export: ByteArray? = null

    override fun configureFlutterEngine(engine: FlutterEngine) {
        super.configureFlutterEngine(engine)
        MethodChannel(engine.dartExecutor.binaryMessenger, "nebula/owner_review")
            .setMethodCallHandler { call, result ->
                if (call.method != "export") {
                    result.notImplemented()
                } else if (pending != null) {
                    result.error("busy", "An export is already open", null)
                } else {
                    try {
                        export = (call.arguments as String).toByteArray(Charsets.UTF_8)
                        pending = result
                        val intent = Intent(Intent.ACTION_CREATE_DOCUMENT).apply {
                            addCategory(Intent.CATEGORY_OPENABLE)
                            type = "application/json"
                            putExtra(Intent.EXTRA_TITLE, "ged-reference-reviews-${System.currentTimeMillis()}.json")
                        }
                        startActivityForResult(intent, 5172)
                    } catch (e: Exception) {
                        pending = null
                        export = null
                        result.error("export", e.message, null)
                    }
                }
            }
    }

    @Deprecated("FlutterActivity result bridge")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
        if (requestCode != 5172) return
        val reply = pending ?: return
        val bytes = export ?: return
        pending = null
        export = null
        val uri = data?.data
        if (resultCode != Activity.RESULT_OK || uri == null) {
            reply.success(false)
            return
        }
        Thread {
            try {
                checkNotNull(contentResolver.openOutputStream(uri, "wt")).use { it.write(bytes) }
                runOnUiThread { reply.success(true) }
            } catch (e: Exception) {
                runOnUiThread { reply.error("export", e.message, null) }
            }
        }.start()
    }
}
