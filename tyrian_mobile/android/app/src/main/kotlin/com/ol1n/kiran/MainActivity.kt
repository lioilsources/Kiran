package com.ol1n.kiran

import android.view.InputDevice
import android.view.KeyEvent
import android.view.MotionEvent
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

/// Gamepad bridge for the `com.tyrian/gamepad` MethodChannel, the Android
/// side of the desktop plugins (macOS GameController, Windows XInput, Linux
/// evdev). Phone controllers (Backbone One, Razer Kishi) and Bluetooth pads
/// arrive as key and motion events; this keeps one state per device and
/// `poll` hands Dart the same maps `GamepadState.fromMap` reads.
///
/// Pad keys are consumed here: unhandled, B falls back to BACK and leaves
/// the game, and the menus read the pad through `poll` as on desktop.
class MainActivity : FlutterActivity() {
    private class Pad {
        var lx = 0f; var ly = 0f; var rx = 0f; var ry = 0f
        var lt = 0f; var rt = 0f
        var hatX = 0f; var hatY = 0f
        val keys = HashSet<Int>()

        fun toMap(): Map<String, Any> = mapOf(
            "lx" to lx.toDouble(), "ly" to ly.toDouble(),
            "rx" to rx.toDouble(), "ry" to ry.toDouble(),
            "a" to (KeyEvent.KEYCODE_BUTTON_A in keys),
            "b" to (KeyEvent.KEYCODE_BUTTON_B in keys),
            "x" to (KeyEvent.KEYCODE_BUTTON_X in keys),
            "y" to (KeyEvent.KEYCODE_BUTTON_Y in keys),
            "lb" to (KeyEvent.KEYCODE_BUTTON_L1 in keys),
            "rb" to (KeyEvent.KEYCODE_BUTTON_R1 in keys),
            "lt" to maxOf(lt, if (KeyEvent.KEYCODE_BUTTON_L2 in keys) 1f else 0f).toDouble(),
            "rt" to maxOf(rt, if (KeyEvent.KEYCODE_BUTTON_R2 in keys) 1f else 0f).toDouble(),
            "du" to (hatY < -0.5f || KeyEvent.KEYCODE_DPAD_UP in keys),
            "dd" to (hatY > 0.5f || KeyEvent.KEYCODE_DPAD_DOWN in keys),
            "dl" to (hatX < -0.5f || KeyEvent.KEYCODE_DPAD_LEFT in keys),
            "dr" to (hatX > 0.5f || KeyEvent.KEYCODE_DPAD_RIGHT in keys),
            "start" to (KeyEvent.KEYCODE_BUTTON_START in keys),
            "back" to (KeyEvent.KEYCODE_BUTTON_SELECT in keys),
        )
    }

    private val pads = LinkedHashMap<Int, Pad>()

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "com.tyrian/gamepad")
            .setMethodCallHandler { call, result ->
                if (call.method == "poll") {
                    pads.keys.retainAll { InputDevice.getDevice(it) != null }
                    result.success(pads.values.map { it.toMap() })
                } else {
                    result.notImplemented()
                }
            }
    }

    private fun isPad(source: Int) =
        source and InputDevice.SOURCE_GAMEPAD == InputDevice.SOURCE_GAMEPAD ||
            source and InputDevice.SOURCE_JOYSTICK == InputDevice.SOURCE_JOYSTICK

    private fun isPadKey(code: Int) =
        KeyEvent.isGamepadButton(code) ||
            code == KeyEvent.KEYCODE_DPAD_UP || code == KeyEvent.KEYCODE_DPAD_DOWN ||
            code == KeyEvent.KEYCODE_DPAD_LEFT || code == KeyEvent.KEYCODE_DPAD_RIGHT ||
            code == KeyEvent.KEYCODE_DPAD_CENTER || code == KeyEvent.KEYCODE_BACK

    override fun dispatchKeyEvent(event: KeyEvent): Boolean {
        if (isPad(event.source) && isPadKey(event.keyCode)) {
            val pad = pads.getOrPut(event.deviceId) { Pad() }
            // A pad's BACK is its B button on some firmwares.
            val code = if (event.keyCode == KeyEvent.KEYCODE_BACK) KeyEvent.KEYCODE_BUTTON_B
            else if (event.keyCode == KeyEvent.KEYCODE_DPAD_CENTER) KeyEvent.KEYCODE_BUTTON_A
            else event.keyCode
            when (event.action) {
                KeyEvent.ACTION_DOWN -> pad.keys.add(code)
                KeyEvent.ACTION_UP -> pad.keys.remove(code)
            }
            return true
        }
        return super.dispatchKeyEvent(event)
    }

    override fun dispatchGenericMotionEvent(event: MotionEvent): Boolean {
        if (isPad(event.source) && event.action == MotionEvent.ACTION_MOVE) {
            val pad = pads.getOrPut(event.deviceId) { Pad() }
            pad.lx = event.getAxisValue(MotionEvent.AXIS_X)
            pad.ly = event.getAxisValue(MotionEvent.AXIS_Y)
            pad.rx = event.getAxisValue(MotionEvent.AXIS_Z)
            pad.ry = event.getAxisValue(MotionEvent.AXIS_RZ)
            pad.lt = maxOf(event.getAxisValue(MotionEvent.AXIS_LTRIGGER),
                event.getAxisValue(MotionEvent.AXIS_BRAKE))
            pad.rt = maxOf(event.getAxisValue(MotionEvent.AXIS_RTRIGGER),
                event.getAxisValue(MotionEvent.AXIS_GAS))
            pad.hatX = event.getAxisValue(MotionEvent.AXIS_HAT_X)
            pad.hatY = event.getAxisValue(MotionEvent.AXIS_HAT_Y)
            return true
        }
        return super.dispatchGenericMotionEvent(event)
    }
}
