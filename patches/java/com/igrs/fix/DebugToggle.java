package com.igrs.fix;

import android.app.Activity;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Toast;

/** Строка «Отладка подключения» в «Быстрых настройках», под «Способом управления». */
public final class DebugToggle {
    private DebugToggle() {}

    public static void attach(Activity a) {
        try {
            String pkg = a.getPackageName();
            int anchorId = a.getResources().getIdentifier("rlControlType", "id", pkg);
            int layoutId = a.getResources().getIdentifier("hmod_debug_row", "layout", pkg);
            View anchor = anchorId == 0 ? null : a.findViewById(anchorId);
            if (anchor == null || layoutId == 0) return;
            ViewGroup parent = (ViewGroup) anchor.getParent();
            final View row = LayoutInflater.from(a).inflate(layoutId, parent, false);
            parent.addView(row, parent.indexOfChild(anchor) + 1);
            final View sw = row.findViewWithTag("switch");
            sw.setActivated(DebugLog.isEnabled());
            row.setOnClickListener(new Click(a, sw));
        } catch (Throwable t) {
            DebugLog.event("DebugToggle: " + t);
        }
    }

    static final class Click implements View.OnClickListener {
        final Activity a;
        final View sw;

        Click(Activity a, View sw) { this.a = a; this.sw = sw; }

        @Override public void onClick(View v) {
            boolean on = !DebugLog.isEnabled();
            DebugLog.setEnabled(on);
            sw.setActivated(on);
            if (on) {
                int id = a.getResources().getIdentifier("hmod_debug_on", "string", a.getPackageName());
                String path = DebugLog.dirPath();
                Toast.makeText(a, id == 0 ? path : a.getString(id, path), Toast.LENGTH_LONG).show();
            }
        }
    }
}
