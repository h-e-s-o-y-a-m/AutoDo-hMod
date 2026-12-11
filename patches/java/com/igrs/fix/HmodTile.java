package com.igrs.fix;

import android.app.PendingIntent;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.service.quicksettings.Tile;
import android.service.quicksettings.TileService;

/** Плитка в шторке: показывает, подключена ли машина, по нажатию открывает приложение. */
public class HmodTile extends TileService {

    static void requestUpdate(Context ctx) {
        try {
            TileService.requestListeningState(ctx, new ComponentName(ctx, HmodTile.class));
        } catch (Throwable ignored) {
        }
    }

    @Override public void onStartListening() {
        update();
    }

    @Override public void onTileAdded() {
        update();
    }

    private void update() {
        Tile t = getQsTile();
        if (t == null) return;
        boolean c = ServiceForeground.isConnected();
        t.setLabel(Txt.t("tile_label"));
        t.setState(c ? Tile.STATE_ACTIVE : Tile.STATE_INACTIVE);
        if (Build.VERSION.SDK_INT >= 29) t.setSubtitle(c ? Txt.t("car_connected") : Txt.t("car_waiting"));
        t.updateTile();
    }

    @Override public void onClick() {
        Intent open = getPackageManager().getLaunchIntentForPackage(getPackageName());
        if (open == null) return;
        open.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_RESET_TASK_IF_NEEDED);
        try {
            if (Build.VERSION.SDK_INT >= 34) {
                startActivityAndCollapse(PendingIntent.getActivity(this, 7310, open,
                        PendingIntent.FLAG_IMMUTABLE | PendingIntent.FLAG_UPDATE_CURRENT));
            } else {
                startActivityAndCollapse(open);
            }
        } catch (Throwable t) {
            DebugLog.event("tile click: " + t);
        }
    }
}
