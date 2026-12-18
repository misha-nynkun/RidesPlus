package e1;

import android.os.Bundle;

import org.suchacharmthing.rides.NfcCompat;

/** Общая база экранов, которым нужен NFC: теперь через reader mode. */
public abstract class b extends e.j {
    @Override
    public void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
    }

    @Override
    public void onResume() {
        super.onResume();
        NfcCompat.enable(this);
    }

    @Override
    public void onPause() {
        NfcCompat.disable(this);
        super.onPause();
    }
}
