package ru.ridesplusplus.app.ui

import android.app.Dialog
import android.content.Context
import android.graphics.Color
import android.graphics.drawable.ColorDrawable
import android.view.LayoutInflater
import android.view.View
import android.view.WindowManager
import android.widget.TextView
import ru.ridesplusplus.app.R

/** Небольшой диалог в стиле Material You. */
object M3MessageDialog {
    fun show(ctx: Context, title: String, message: String, positive: String, onOk: Runnable? = null) {
        val dialog = Dialog(ctx)
        dialog.requestWindowFeature(android.view.Window.FEATURE_NO_TITLE)
        dialog.setContentView(LayoutInflater.from(ctx).inflate(R.layout.dialog_bank, null))
        dialog.setCancelable(true)
        dialog.setCanceledOnTouchOutside(true)
        dialog.window?.let { window ->
            window.setBackgroundDrawable(ColorDrawable(Color.TRANSPARENT))
            val width = (ctx.resources.displayMetrics.widthPixels * 0.92f).toInt()
            window.setLayout(width, WindowManager.LayoutParams.WRAP_CONTENT)
            window.attributes = window.attributes.apply {
                windowAnimations = R.style.Animation_Rides_Dialog
            }
        }
        dialog.findViewById<TextView>(R.id.dialogTitle)?.text = title
        dialog.findViewById<TextView>(R.id.dialogMessage)?.text = message
        dialog.findViewById<View>(R.id.dialogNegative)?.visibility = View.GONE
        dialog.findViewById<TextView>(R.id.dialogPositive)?.let { positiveView ->
            positiveView.text = positive
            positiveView.setOnClickListener {
                dialog.dismiss()
                onOk?.run()
            }
        }
        dialog.show()
    }
}
