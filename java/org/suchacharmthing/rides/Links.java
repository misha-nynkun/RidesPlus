package org.suchacharmthing.rides;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.net.Uri;
import android.widget.Toast;

public final class Links {
    public static final String CHANNEL = "https://t.me/Rides_SPB";
    public static final String FOURPDA = "https://4pda.to/forum/index.php?showtopic=1131867#entry146552488";
    public static final String SHRIMP = "https://t.me/ShrimpAgent?start=ref_uGIC7MPF0O";

    private Links() {}

    public static void openTelegram(Activity activity) {
        openChannel(activity);
    }

    public static void openChannel(Activity activity) {
        openUrl(activity, CHANNEL);
    }

    public static void openFourpda(Activity activity) {
        openUrl(activity, FOURPDA);
    }

    public static void openShrimp(Activity activity) {
        openUrl(activity, SHRIMP);
    }

    private static void openUrl(Activity activity, String url) {
        if (activity == null) return;
        try {
            activity.startActivity(new Intent(Intent.ACTION_VIEW, Uri.parse(url)));
        } catch (ActivityNotFoundException e) {
            Toast.makeText(activity, "Не удалось открыть ссылку", Toast.LENGTH_SHORT).show();
        }
    }

    public static void donate(Activity activity) {
        openChannel(activity);
    }
}
