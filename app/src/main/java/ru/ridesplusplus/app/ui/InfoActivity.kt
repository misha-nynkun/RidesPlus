package ru.ridesplusplus.app.ui

import android.os.Bundle
import com.google.android.material.button.MaterialButton
import ru.ridesplusplus.app.R
import ru.ridesplusplus.app.core.UiMotion

class InfoActivity : BaseActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_info)
        findViewById<MaterialButton>(R.id.ibBack).setOnClickListener { goBack() }
        UiMotion.enterScreen(this)
    }
}
