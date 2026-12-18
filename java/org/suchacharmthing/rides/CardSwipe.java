package org.suchacharmthing.rides;

import android.app.Activity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;

import java.lang.reflect.Method;
import java.util.WeakHashMap;

/**
 * Позволяет листать вкладки карты («Остаток», «Изменения», «Инфо») свайпом
 * в любом месте экрана карты, а не только по области ViewPager.
 */
public final class CardSwipe {
    private static final WeakHashMap<Activity, State> STATES = new WeakHashMap<>();

    private static final class State {
        float downX;
        float downY;
        boolean insidePager;
        boolean swiping;
        View pager;
        Method getCurrentItem;
        Method setCurrentItem;
    }

    private CardSwipe() {}

    /** true — событие обработано свайпом и его не нужно передавать дальше. */
    public static boolean intercept(Activity activity, MotionEvent event) {
        if (activity == null || event == null) return false;
        State state = STATES.get(activity);
        if (state == null) {
            state = new State();
            STATES.put(activity, state);
        }
        int action = event.getActionMasked();

        if (action == MotionEvent.ACTION_DOWN) {
            state.swiping = false;
            state.downX = event.getRawX();
            state.downY = event.getRawY();
            state.insidePager = isInsidePager(activity, state, state.downX, state.downY);
            return false;
        }
        if (state.insidePager) return false;

        if (action == MotionEvent.ACTION_MOVE) {
            float x = event.getRawX();
            float y = event.getRawY();
            float dx = x - state.downX;
            float dy = y - state.downY;
            if (!state.swiping) {
                float slop = ViewConfiguration.get(activity).getScaledTouchSlop() * 2f;
                if (Math.abs(dx) > slop && Math.abs(dx) > Math.abs(dy) * 1.4f) {
                    state.swiping = true;
                    cancelChildGesture(activity, event);
                    return true;
                }
            } else {
                return true;
            }
            return false;
        }

        if (action == MotionEvent.ACTION_UP) {
            if (!state.swiping) return false;
            float dx = event.getRawX() - state.downX;
            float min = 48f * activity.getResources().getDisplayMetrics().density;
            if (Math.abs(dx) >= min) {
                switchPage(activity, state, dx < 0f ? 1 : -1);
            }
            state.swiping = false;
            return true;
        }

        if (action == MotionEvent.ACTION_CANCEL) {
            if (state.swiping) {
                state.swiping = false;
                return true;
            }
        }
        return false;
    }

    private static boolean isInsidePager(Activity activity, State state, float rawX, float rawY) {
        if (state.pager == null || state.pager.getParent() == null) {
            int id = activity.getResources().getIdentifier(
                    "pagerInfo", "id", activity.getPackageName());
            state.pager = id == 0 ? null : activity.findViewById(id);
        }
        View pager = state.pager;
        if (pager == null) return false;
        int[] loc = new int[2];
        pager.getLocationOnScreen(loc);
        int w = pager.getWidth();
        int h = pager.getHeight();
        return w > 0 && h > 0
                && rawX >= loc[0] && rawX <= loc[0] + w
                && rawY >= loc[1] && rawY <= loc[1] + h;
    }

    private static void cancelChildGesture(Activity activity, MotionEvent source) {
        try {
            View content = activity.findViewById(android.R.id.content);
            if (content == null) return;
            MotionEvent cancel = MotionEvent.obtain(source);
            cancel.setAction(MotionEvent.ACTION_CANCEL);
            content.dispatchTouchEvent(cancel);
            cancel.recycle();
        } catch (Throwable ignored) {
        }
    }

    private static void switchPage(Activity activity, State state, int direction) {
        try {
            View pager = state.pager;
            if (pager == null) return;
            if (state.getCurrentItem == null || state.setCurrentItem == null) {
                state.getCurrentItem = pager.getClass().getMethod("getCurrentItem");
                state.setCurrentItem = pager.getClass().getMethod(
                        "setCurrentItem", int.class);
            }
            int current = (Integer) state.getCurrentItem.invoke(pager);
            // ViewPager сам ограничит номер страницы допустимым диапазоном.
            state.setCurrentItem.invoke(pager, current + direction);
        } catch (Throwable ignored) {
        }
    }
}
