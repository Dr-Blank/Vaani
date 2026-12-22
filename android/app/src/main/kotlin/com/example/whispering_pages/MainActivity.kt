package dr.blank.vaani

import android.os.StatFs
import com.ryanheise.audioservice.AudioServiceActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

// audio_service needs its own activity to share the engine with the
// playback service; extend it so our channels register on that engine.
class MainActivity: AudioServiceActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "vaani/storage")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    // Bytes free to this app on the volume holding the path.
                    "freeBytes" -> try {
                        result.success(StatFs(call.argument<String>("path")!!).availableBytes)
                    } catch (e: IllegalArgumentException) {
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }
    }
}
