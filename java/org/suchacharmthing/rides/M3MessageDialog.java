package org.suchacharmthing.rides;

import android.app.Dialog;
import android.content.Context;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.view.LayoutInflater;
import android.view.View;
import android.view.WindowManager;
import android.widget.TextView;

/** Small rounded Material You message dialog used by the custom settings screen. */
public final class M3MessageDialog {
    private M3MessageDialog() {}

    public static void show(Context ctx, String title, String message,
                            String positive, Runnable onOk) {
        int layout = ctx.getResources().getIdentifier(
                "dialog_bank", "layout", ctx.getPackageName());
        if (layout == 0) return;
        Dialog dialog = new Dialog(ctx);
        dialog.requestWindowFeature(android.view.Window.FEATURE_NO_TITLE);
        dialog.setContentView(LayoutInflater.from(ctx).inflate(layout, null));
        dialog.setCancelable(true);
        dialog.setCanceledOnTouchOutside(true);
        if (dialog.getWindow() != null) {
            dialog.getWindow().setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
            int width = (int) (ctx.getResources().getDisplayMetrics().widthPixels * 0.92f);
            dialog.getWindow().setLayout(width, WindowManager.LayoutParams.WRAP_CONTENT);
        }
        TextView titleView = (TextView) dialog.findViewById(id(ctx, "dialogTitle"));
        TextView messageView = (TextView) dialog.findViewById(id(ctx, "dialogMessage"));
        View positiveView = dialog.findViewById(id(ctx, "dialogPositive"));
        View negativeView = dialog.findViewById(id(ctx, "dialogNegative"));
        if (titleView != null) titleView.setText(title);
        if (messageView != null) messageView.setText(message);
        if (negativeView != null) negativeView.setVisibility(View.GONE);
        if (positiveView instanceof TextView) {
            ((TextView) positiveView).setText(positive);
            positiveView.setOnClickListener(v -> {
                dialog.dismiss();
                if (onOk != null) onOk.run();
            });
        }
        dialog.show();
    }

    private static int id(Context ctx, String name) {
        return ctx.getResources().getIdentifier(name, "id", ctx.getPackageName());
    }
}
