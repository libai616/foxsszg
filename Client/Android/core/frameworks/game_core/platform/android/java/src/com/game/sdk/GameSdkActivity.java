package com.game.sdk;

import android.content.Intent;
import android.content.res.Configuration;
import android.os.Build;
import android.os.Bundle;
import android.util.Log;
import android.view.KeyEvent;
import android.widget.Toast;

import com.game.core.GameActivity;
import com.game.core.GameHelper;

public class GameSdkActivity extends GameActivity {

    private static final String TAG = "GameSdkActivity";

    /** 目标帧率（Hz）。0 = 不主动请求，跟随系统 */
    private static final float TARGET_REFRESH_RATE = 0.0f;

    @Override
    protected void onCreate(final Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        applyHighRefreshRate(TARGET_REFRESH_RATE);
    }

    @Override
    public void onWindowFocusChanged(boolean hasFocus) {
        super.onWindowFocusChanged(hasFocus);
        if (hasFocus) {
            // 部分机型在恢复焦点后会重置，重新请求
            applyHighRefreshRate(TARGET_REFRESH_RATE);
        }
    }

    /**
     * 请求高刷新率。
     *
     * 用反射调用，避免依赖 android-30+ 的编译 SDK：
     *   - Android 11+ (API 30): Window.setFrameRate(float, int)
     *   - Android 6+  (API 23): WindowManager.LayoutParams.preferredRefreshRate 字段
     *
     * 都失败则静默忽略（低版本设备无此概念）。
     */
    private void applyHighRefreshRate(final float rate) {
        if (rate <= 0.0f) {
            return;
        }

        // 方式 1：Window.setFrameRate(float, int) —— Android 11+
        if (Build.VERSION.SDK_INT >= 30) {
            try {
                Class<?> windowCls = android.view.Window.class;
                java.lang.reflect.Method m = windowCls.getMethod(
                        "setFrameRate", float.class, int.class);
                // FRAME_RATE_COMPATIBILITY_DEFAULT = 0
                m.invoke(getWindow(), rate, 0);
                Log.i(TAG, "setFrameRate(" + rate + ") invoked");
                return;
            } catch (Throwable t) {
                Log.w(TAG, "setFrameRate failed: " + t);
            }
        }

        // 方式 2：WindowManager.LayoutParams.preferredRefreshRate —— Android 6+
        if (Build.VERSION.SDK_INT >= 23) {
            try {
                android.view.WindowManager.LayoutParams lp = getWindow().getAttributes();
                java.lang.reflect.Field f = android.view.WindowManager.LayoutParams.class
                        .getField("preferredRefreshRate");
                f.setFloat(lp, rate);
                getWindow().setAttributes(lp);
                Log.i(TAG, "preferredRefreshRate=" + rate + " applied");
            } catch (Throwable t) {
                Log.w(TAG, "preferredRefreshRate failed: " + t);
            }
        }
    }
}
