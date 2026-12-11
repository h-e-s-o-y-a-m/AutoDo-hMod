package com.igrs.fix;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;

/** Убирает из стартового запроса разрешения, которые приложению не нужны (SMS/MMS/WAP push). */
public final class PermFilter {
    private static final Set<String> UNUSED = new HashSet<>(Arrays.asList(
            "android.permission.RECEIVE_WAP_PUSH",
            "android.permission.RECEIVE_MMS",
            "android.permission.RECEIVE_SMS",
            "android.permission.READ_SMS"));

    private PermFilter() {}

    public static String[] filter(String[] perms) {
        if (perms == null) return new String[0];
        ArrayList<String> out = new ArrayList<>(perms.length);
        for (String p : perms) {
            if (p != null && !UNUSED.contains(p) && !out.contains(p)) out.add(p);
        }
        return out.toArray(new String[0]);
    }
}
