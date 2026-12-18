package org.suchacharmthing.rides;

import android.app.Activity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.DecelerateInterpolator;

/** Лёгкие Material-анимации: появление экрана и отклик карточек на нажатие. */
public final class UiMotion {
    private static final long ENTER_DURATION = 300L;

    private UiMotion() {}

    public static void enterScreen(final Activity activity) {
        if (activity == null || activity.getWindow() == null) return;
        final View decor = activity.getWindow().getDecorView();
        if (decor == null) return;
        decor.post(() -> {
            try {
                if (activity.isFinishing() || activity.isDestroyed()) return;
                animateContent(activity);
            } catch (Throwable ignored) {
            }
        });
    }

    private static void animateContent(Activity activity) {
        View content = activity.findViewById(android.R.id.content);
        if (!(content instanceof ViewGroup)) return;
        ViewGroup root = (ViewGroup) content;
        if (root.getChildCount() == 0) return;
        View first = root.getChildAt(0);
        if (!(first instanceof ViewGroup)) return;
        ViewGroup rootGroup = (ViewGroup) first;

        ViewGroup target = findScrollContent(rootGroup);
        if (target == null) target = rootGroup;
        stagger(target);
    }

    private static ViewGroup findScrollContent(ViewGroup root) {
        for (int i = 0; i < root.getChildCount(); i++) {
            View child = root.getChildAt(i);
            if (!(child instanceof ViewGroup)) continue;
            String name = child.getClass().getName();
            if (name.endsWith("NestedScrollView")) {
                ViewGroup scroll = (ViewGroup) child;
                if (scroll.getChildCount() > 0 && scroll.getChildAt(0) instanceof ViewGroup) {
                    return (ViewGroup) scroll.getChildAt(0);
                }
            }
        }
        return null;
    }

    private static void stagger(ViewGroup group) {
        int visible = 0;
        for (int i = 0; i < group.getChildCount(); i++) {
            if (group.getChildAt(i).getVisibility() == View.VISIBLE) visible++;
        }
        if (visible == 0) return;
        long step = Math.min(42L, 300L / Math.max(1, visible - 1));
        float dy = 14f * group.getResources().getDisplayMetrics().density;
        int index = 0;
        for (int i = 0; i < group.getChildCount(); i++) {
            View child = group.getChildAt(i);
            if (child.getVisibility() != View.VISIBLE) continue;
            long delay = index * step;
            float targetAlpha = child.getAlpha();
            child.setAlpha(0f);
            child.setTranslationY(dy);
            child.animate()
                    .alpha(targetAlpha)
                    .translationY(0f)
                    .setStartDelay(delay)
                    .setDuration(ENTER_DURATION)
                    .setInterpolator(new DecelerateInterpolator(1.6f))
                    .start();
            index++;
        }
    }

    /** Мягкое уменьшение карточки при нажатии; не мешает обычному OnClickListener. */
    public static void press(final View view) {
        if (view == null) return;
        view.setOnTouchListener((v, event) -> {
            switch (event.getActionMasked()) {
                case MotionEvent.ACTION_DOWN:
                    v.animate().cancel();
                    v.animate().scaleX(0.97f).scaleY(0.97f)
                            .setDuration(90L)
                            .setInterpolator(new DecelerateInterpolator())
                            .start();
                    break;
                case MotionEvent.ACTION_UP:
                case MotionEvent.ACTION_CANCEL:
                    v.animate().cancel();
                    v.animate().scaleX(1f).scaleY(1f)
                            .setDuration(160L)
                            .setInterpolator(new DecelerateInterpolator())
                            .start();
                    break;
                default:
                    break;
            }
            return false;
        });
    }
}
