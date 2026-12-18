package org.suchacharmthing.rides;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.DecelerateInterpolator;
import android.widget.TextView;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;
import java.util.TimeZone;

/** Fills the expandable payment / ride / transfer cards in the "Изменения" tab. */
public final class RideDetailsBinder {
    private static final String TZ = "GMT+3";

    private RideDetailsBinder() {}

    public static void bind(View root, Object card) {
        if (root == null) return;
        CardTimer data = CardTimer.from(card);
        if (data == null) return;
        Context ctx = root.getContext();
        if (data.type == 3) {
            // BSK stores days, not rubles; keep its compact date-only presentation.
            hide(root, ctx, "ivPaymentChevron");
            hide(root, ctx, "ivRideChevron");
            hide(root, ctx, "cardTrips");
            return;
        }
        bindToggle(root, ctx, "cardPayment", "paymentDetails", "ivPaymentChevron");
        bindToggle(root, ctx, "cardRide", "rideDetails", "ivRideChevron");
        bindToggle(root, ctx, "cardTrips", "tripsDetails", "ivTripsChevron");

        setText(root, ctx, "tvPaymentFull",
                data.paymentDate > 0L ? "Когда: " + date(data.paymentDate)
                        : data.paymentResource > 0L
                        ? "Дата пополнения не прочитана"
                        : "Пополнений по этой карте ещё не было.");
        setText(root, ctx, "tvPaymentAmount",
                "Сумма: " + money(data.paymentResource) + " · Баланс: " + money(data.resource));
        setText(root, ctx, "tvPaymentCardNumber", "Карта: " + pretty(data.number));

        setText(root, ctx, "tvRideFull",
                data.rideDate > 0L ? "Когда: " + date(data.rideDate)
                        : data.rideResource > 0L
                        ? "Дата поездки не прочитана"
                        : "Поездок по этой карте ещё не было.");
        setText(root, ctx, "tvRideAmount", "Списано: " + money(data.rideResource));
        setText(root, ctx, "tvRideHint",
                "Последняя операция по карте. Метро обнуляет таймер «60 минут».");

        int left = data.secondsLeft();
        String timer = left > 0
                ? "Таймер «60 минут» активен · осталось " + clock(left)
                : "Таймер «60 минут» не активен";
        setText(root, ctx, "tvTransferStatus", timer);
        setText(root, ctx, "tvTrip1", tripLine("1-я поездка", data.firstRide));
        setText(root, ctx, "tvTrip2", tripLine("2-я поездка", data.secondRide));
        setText(root, ctx, "tvTrip3", tripLine("3-я поездка", data.thirdRide));
        int next = left > 0 ? data.nextFare() : 65;
        setText(root, ctx, "tvTripNextFare", "Следующая поездка: " + next + " ₽");
        setText(root, ctx, "tvTripsSummary",
                left > 0 ? "Таймер активен · следующая " + next + " ₽"
                        : "Наземный транспорт · " + data.busCounter + " поездок");
    }

    private static void bindToggle(View root, final Context ctx, String cardId,
                                   String detailsId, String chevronId) {
        final View card = find(root, ctx, cardId);
        final View details = find(root, ctx, detailsId);
        final View chevron = find(root, ctx, chevronId);
        if (card == null || details == null) return;
        details.setVisibility(View.GONE);
        if (chevron != null) chevron.setRotation(0f);
        card.setOnClickListener(v -> {
            boolean show = details.getVisibility() != View.VISIBLE;
            animateToggle(details, show);
            if (chevron != null) {
                chevron.animate().cancel();
                chevron.animate().rotation(show ? 180f : 0f)
                        .setDuration(220L)
                        .setInterpolator(new DecelerateInterpolator())
                        .start();
            }
        });
    }

    private static void animateToggle(final View details, final boolean show) {
        Object running = details.getTag();
        if (running instanceof Animator) {
            ((Animator) running).cancel();
            details.setTag(null);
        }
        final ViewGroup.LayoutParams lp = details.getLayoutParams();
        if (lp == null) {
            details.setVisibility(show ? View.VISIBLE : View.GONE);
            return;
        }
        details.animate().cancel();
        if (show) {
            int width = details.getWidth();
            if (width <= 0 && details.getParent() instanceof View) {
                View parent = (View) details.getParent();
                width = parent.getWidth() - parent.getPaddingLeft() - parent.getPaddingRight();
            }
            details.setVisibility(View.VISIBLE);
            if (width <= 0) {
                lp.height = ViewGroup.LayoutParams.WRAP_CONTENT;
                details.requestLayout();
                details.setAlpha(0f);
                details.animate().alpha(1f).setDuration(200L).start();
                return;
            }
            details.measure(View.MeasureSpec.makeMeasureSpec(width, View.MeasureSpec.EXACTLY),
                    View.MeasureSpec.makeMeasureSpec(0, View.MeasureSpec.UNSPECIFIED));
            int targetHeight = details.getMeasuredHeight();
            if (targetHeight <= 0) {
                lp.height = ViewGroup.LayoutParams.WRAP_CONTENT;
                details.requestLayout();
                details.setAlpha(0f);
                details.animate().alpha(1f).setDuration(200L).start();
                return;
            }
            lp.height = 0;
            details.requestLayout();
            details.setAlpha(0.35f);
            ValueAnimator animator = ValueAnimator.ofInt(0, targetHeight);
            animator.setDuration(240L);
            animator.setInterpolator(new DecelerateInterpolator());
            animator.addUpdateListener(a -> {
                lp.height = (Integer) a.getAnimatedValue();
                details.requestLayout();
            });
            animator.addListener(new AnimatorListenerAdapter() {
                @Override
                public void onAnimationEnd(Animator animation) {
                    lp.height = ViewGroup.LayoutParams.WRAP_CONTENT;
                    details.requestLayout();
                    details.setAlpha(1f);
                    details.setTag(null);
                }
            });
            details.setTag(animator);
            animator.start();
            details.animate().alpha(1f).setDuration(220L).start();
        } else {
            int startHeight = details.getHeight();
            if (startHeight <= 0) {
                details.setVisibility(View.GONE);
                lp.height = ViewGroup.LayoutParams.WRAP_CONTENT;
                return;
            }
            ValueAnimator animator = ValueAnimator.ofInt(startHeight, 0);
            animator.setDuration(200L);
            animator.setInterpolator(new DecelerateInterpolator());
            animator.addUpdateListener(a -> {
                lp.height = (Integer) a.getAnimatedValue();
                details.requestLayout();
            });
            animator.addListener(new AnimatorListenerAdapter() {
                @Override
                public void onAnimationEnd(Animator animation) {
                    details.setVisibility(View.GONE);
                    lp.height = ViewGroup.LayoutParams.WRAP_CONTENT;
                    details.setAlpha(1f);
                    details.setTag(null);
                    details.requestLayout();
                }
            });
            details.setTag(animator);
            animator.start();
        }
    }

    private static View find(View root, Context ctx, String name) {
        int id = ctx.getResources().getIdentifier(name, "id", ctx.getPackageName());
        return id == 0 ? null : root.findViewById(id);
    }

    private static void hide(View root, Context ctx, String name) {
        View view = find(root, ctx, name);
        if (view != null) view.setVisibility(View.GONE);
    }

    private static void setText(View root, Context ctx, String name, String value) {
        View view = find(root, ctx, name);
        if (view instanceof TextView) ((TextView) view).setText(value);
    }

    private static String tripLine(String prefix, long time) {
        return time > 0L ? prefix + ": " + date(time) : prefix + ": —";
    }

    private static String date(long millis) {
        try {
            SimpleDateFormat fmt = new SimpleDateFormat("d MMMM yyyy, HH:mm",
                    new Locale("ru", "RU"));
            fmt.setTimeZone(TimeZone.getTimeZone(TZ));
            return fmt.format(new Date(millis));
        } catch (Throwable ignored) {
            return "—";
        }
    }

    private static String money(long rubles) {
        return Math.max(0L, rubles) + " ₽";
    }

    private static String clock(int seconds) {
        return String.format(Locale.US, "%d:%02d", seconds / 60, seconds % 60);
    }

    private static String pretty(String number) {
        if (number == null || number.length() == 0) return "не прочитан";
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < number.length(); i++) {
            if (i > 0 && i % 4 == 0) sb.append(' ');
            sb.append(number.charAt(i));
        }
        return sb.toString();
    }
}
