package org.suchacharmthing.rides;

import android.app.Activity;
import android.app.Dialog;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.view.LayoutInflater;
import android.view.View;
import android.view.WindowManager;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

import java.lang.reflect.Field;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/** Copies the exact card number, then lets the user choose an installed bank app. */
public final class BankLauncher {
    private static final String[] KNOWN_PACKAGES = {
            "com.idamob.tinkoff.android",
            "ru.alfabank.mobile.android",
            "ru.sberbankmobile",
            "ru.vtb24.mobilebanking.android",
            "ru.gazprombank.android.mobilebank",
            "ru.raiffeisennews",
            "ru.rosbank.android",
            "ru.sovcombank.mobilebank",
            "ru.openbank.mobile",
            "ru.mts.bank",
            "ru.psbank.mobilebank",
            "ru.uralsib.mobilebank",
            "ru.akbars.mobilebank",
            "ru.homecredit.mobilebank",
            "ru.ozon.fintech",
            "com.yandex.bank"
    };

    private static final String[] LABEL_MARKERS = {
            "банк", "bank", "сбер", "тинькофф", "tinkoff", "альфа", "alfa",
            "втб", "vtb", "газпромбанк", "raiffeisen", "райф", "росбанк",
            "совком", "открытие", "мтс банк", "псб", "уралсиб", "ак барс",
            "хоум кредит", "ozon bank", "яндекс банк"
    };

    private BankLauncher() {}

    /** Called from the Info tab; finds the button and binds the current card number. */
    public static void bindInfoTab(View root) {
        if (root == null) return;
        int id = root.getResources().getIdentifier(
                "btnTopUpBank", "id", root.getContext().getPackageName());
        if (id == 0) return;
        View button = root.findViewById(id);
        if (button == null) return;
        CardTimer card = currentCard();
        if (card == null || card.number == null || card.number.length() < 10) {
            button.setOnClickListener(v -> Toast.makeText(v.getContext(),
                    "Номер карты не прочитан", Toast.LENGTH_SHORT).show());
            return;
        }
        button.setOnClickListener(v -> confirm(v.getContext(), card.number, card.name));
    }

    private static CardTimer currentCard() {
        try {
            Class<?> cls = Class.forName("e1.r");
            Field field = cls.getField("U");
            return CardTimer.from(field.get(null));
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static void confirm(Context ctx, String number, String cardName) {
        Dialog dialog = dialog(ctx, true);
        if (dialog == null) return;
        String name = cardName == null || cardName.length() == 0 ? "Подорожник" : cardName;
        ((TextView) dialog.findViewById(id(ctx, "dialogTitle")))
                .setText("Пополнить «" + name + "»");
        ((TextView) dialog.findViewById(id(ctx, "dialogMessage")))
                .setText("Номер карты:\n" + pretty(number)
                        + "\n\nСначала скопируем номер, затем откроем банк. Вставьте номер"
                        + " в поле пополнения.");
        ((TextView) dialog.findViewById(id(ctx, "dialogPositive")))
                .setText("Скопировать и открыть");
        dialog.findViewById(id(ctx, "dialogNegative")).setOnClickListener(v -> dialog.dismiss());
        dialog.findViewById(id(ctx, "dialogPositive")).setOnClickListener(v -> {
            dialog.dismiss();
            copy(ctx, number);
            chooser(ctx);
        });
        dialog.show();
    }

    private static void chooser(Context ctx) {
        List<BankApp> banks = installedBanks(ctx);
        Dialog dialog = dialog(ctx, true);
        if (dialog == null) return;
        TextView message = (TextView) dialog.findViewById(id(ctx, "dialogMessage"));
        LinearLayout list = (LinearLayout) dialog.findViewById(id(ctx, "dialogList"));
        View scroll = dialog.findViewById(id(ctx, "dialogListScroll"));
        View positive = dialog.findViewById(id(ctx, "dialogPositive"));
        View negative = dialog.findViewById(id(ctx, "dialogNegative"));
        negative.setOnClickListener(v -> dialog.dismiss());
        if (banks.isEmpty()) {
            ((TextView) dialog.findViewById(id(ctx, "dialogTitle"))).setText("Банк не найден");
            message.setText("Номер скопирован. Откройте приложение банка вручную"
                    + " и вставьте номер карты в поле пополнения.");
            ((TextView) negative).setText("ОК");
            positive.setVisibility(View.GONE);
        } else {
            ((TextView) dialog.findViewById(id(ctx, "dialogTitle"))).setText("Открыть банк");
            message.setText("Выберите приложение, в котором хотите пополнить карту:");
            positive.setVisibility(View.GONE);
            if (scroll != null) {
                scroll.setVisibility(View.VISIBLE);
                int max = (int) (300 * ctx.getResources().getDisplayMetrics().density);
                int rowHeight = (int) (56 * ctx.getResources().getDisplayMetrics().density);
                scroll.getLayoutParams().height = Math.min(max, rowHeight * banks.size());
                scroll.requestLayout();
            }
            LayoutInflater inflater = LayoutInflater.from(ctx);
            int rowId = ctx.getResources().getIdentifier(
                    "bank_row", "layout", ctx.getPackageName());
            for (final BankApp bank : banks) {
                View row = inflater.inflate(rowId, list, false);
                if (row instanceof TextView) ((TextView) row).setText(bank.label);
                row.setOnClickListener(v -> {
                    dialog.dismiss();
                    openBank(ctx, bank.packageName);
                });
                list.addView(row);
            }
        }
        dialog.show();
    }

    private static Dialog dialog(Context ctx, boolean cancelable) {
        int layout = ctx.getResources().getIdentifier(
                "dialog_bank", "layout", ctx.getPackageName());
        if (layout == 0) return null;
        Dialog dialog = new Dialog(ctx);
        dialog.requestWindowFeature(android.view.Window.FEATURE_NO_TITLE);
        dialog.setContentView(LayoutInflater.from(ctx).inflate(layout, null));
        dialog.setCancelable(cancelable);
        dialog.setCanceledOnTouchOutside(cancelable);
        if (dialog.getWindow() != null) {
            dialog.getWindow().setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
            int width = (int) (ctx.getResources().getDisplayMetrics().widthPixels * 0.92f);
            dialog.getWindow().setLayout(width, WindowManager.LayoutParams.WRAP_CONTENT);
        }
        return dialog;
    }

    private static int id(Context ctx, String name) {
        return ctx.getResources().getIdentifier(name, "id", ctx.getPackageName());
    }

    private static void openBank(Context ctx, String packageName) {
        try {
            Intent launch = ctx.getPackageManager().getLaunchIntentForPackage(packageName);
            if (launch == null) {
                Toast.makeText(ctx, "Не удалось открыть банк", Toast.LENGTH_SHORT).show();
                return;
            }
            if (!(ctx instanceof Activity)) {
                launch.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            }
            ctx.startActivity(launch);
        } catch (Throwable e) {
            Toast.makeText(ctx, "Не удалось открыть банк", Toast.LENGTH_SHORT).show();
        }
    }

    private static void copy(Context ctx, String number) {
        try {
            ClipboardManager cm = (ClipboardManager) ctx.getSystemService(Context.CLIPBOARD_SERVICE);
            if (cm != null) {
                cm.setPrimaryClip(ClipData.newPlainText("Подорожник", number));
                Toast.makeText(ctx, "Номер карты скопирован", Toast.LENGTH_SHORT).show();
            }
        } catch (Throwable ignored) {
        }
    }

    private static List<BankApp> installedBanks(Context ctx) {
        final PackageManager pm = ctx.getPackageManager();
        final Set<String> known = new HashSet<>();
        Collections.addAll(known, KNOWN_PACKAGES);
        final List<BankApp> result = new ArrayList<>();
        final Set<String> seen = new HashSet<>();
        try {
            Intent main = new Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_LAUNCHER);
            List<ResolveInfo> apps = pm.queryIntentActivities(main, 0);
            for (ResolveInfo info : apps) {
                if (info.activityInfo == null) continue;
                String pkg = info.activityInfo.packageName;
                if (pkg == null || pkg.equals(ctx.getPackageName()) || seen.contains(pkg)) continue;
                String label;
                try {
                    label = info.loadLabel(pm).toString();
                } catch (Throwable ignored) {
                    label = pkg;
                }
                if (known.contains(pkg) || looksLikeBank(label)) {
                    seen.add(pkg);
                    result.add(new BankApp(label, pkg));
                }
            }
        } catch (Throwable ignored) {
        }
        Collections.sort(result, new Comparator<BankApp>() {
            @Override
            public int compare(BankApp a, BankApp b) {
                return a.label.compareToIgnoreCase(b.label);
            }
        });
        return result;
    }

    private static boolean looksLikeBank(String label) {
        if (label == null) return false;
        String lower = label.toLowerCase();
        for (String marker : LABEL_MARKERS) {
            if (lower.contains(marker)) return true;
        }
        return false;
    }

    private static String pretty(String number) {
        if (number == null) return "";
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < number.length(); i++) {
            if (i > 0 && i % 4 == 0) sb.append(' ');
            sb.append(number.charAt(i));
        }
        return sb.toString();
    }

    private static final class BankApp {
        final String label;
        final String packageName;

        BankApp(String label, String packageName) {
            this.label = label;
            this.packageName = packageName;
        }
    }
}
