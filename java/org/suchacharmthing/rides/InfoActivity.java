package org.suchacharmthing.rides;

import android.os.Bundle;
import android.view.View;

import e.j;

public final class InfoActivity extends j {
    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        ThemeManager.apply(this);
        int layout = getResources().getIdentifier("activity_info", "layout", getPackageName());
        if (layout == 0) {
            finish();
            return;
        }
        setContentView(layout);
        UiMotion.enterScreen(this);
    }

    public void onBackClick(View view) {
        finish();
    }
}
