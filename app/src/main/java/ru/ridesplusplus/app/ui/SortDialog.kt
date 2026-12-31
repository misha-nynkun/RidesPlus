package ru.ridesplusplus.app.ui

import android.app.Dialog
import android.content.Context
import android.graphics.Color
import android.graphics.drawable.ColorDrawable
import android.view.LayoutInflater
import android.view.View
import android.view.WindowManager
import android.widget.LinearLayout
import android.widget.TextView
import ru.ridesplusplus.app.R
import ru.ridesplusplus.app.core.PrefKeys
import ru.ridesplusplus.app.core.ThemeManager
import ru.ridesplusplus.app.data.CardInfo

object SortDialog {
    private val VALUES = arrayOf("name", "date", "nameReverse", "dateReverse")
    private val LABELS = arrayOf(
        "По названию",
        "По дате обновления",
        "По названию (обратный порядок)",
        "По дате (обратный порядок)",
    )

    fun labelFor(ctx: Context): String {
        val value = ThemeManager.prefs(ctx).getString(PrefKeys.SORT_TYPE, "name") ?: "name"
        val index = VALUES.indexOf(value)
        return LABELS[if (index >= 0) index else 0]
    }

    fun sort(cards: MutableList<CardInfo>, ctx: Context) {
        val value = ThemeManager.prefs(ctx).getString(PrefKeys.SORT_TYPE, "name") ?: "name"
        when (value) {
            "date" -> cards.sortBy { it.date }
            "nameReverse" -> cards.sortByDescending { it.name.lowercase() }
            "dateReverse" -> cards.sortByDescending { it.date }
            else -> cards.sortBy { it.name.lowercase() }
        }
    }

    fun show(ctx: Context, onChanged: Runnable?) {
        val current = ThemeManager.prefs(ctx).getString(PrefKeys.SORT_TYPE, "name") ?: "name"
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
        dialog.findViewById<TextView>(R.id.dialogTitle)?.text = "Сортировка карт"
        dialog.findViewById<TextView>(R.id.dialogMessage)?.text = "Выберите порядок карт в списке:"
        dialog.findViewById<View>(R.id.dialogPositive)?.visibility = View.GONE
        dialog.findViewById<TextView>(R.id.dialogNegative)?.let { negative ->
            negative.text = "Отмена"
            negative.setOnClickListener { dialog.dismiss() }
        }
        val scroll = dialog.findViewById<View>(R.id.dialogListScroll)
        val list = dialog.findViewById<LinearLayout>(R.id.dialogList)
        scroll?.visibility = View.VISIBLE
        val density = ctx.resources.displayMetrics.density
        scroll?.layoutParams?.height = (56 * density * VALUES.size).toInt()
        scroll?.requestLayout()

        val primary = ThemeManager.color(ctx, com.google.android.material.R.attr.colorPrimary, ThemeManager.DEFAULT_ACCENT)
        val normal = ThemeManager.color(ctx, com.google.android.material.R.attr.colorOnSurface, 0xFF1A1C19.toInt())
        val inflater = LayoutInflater.from(ctx)
        for (i in VALUES.indices) {
            val value = VALUES[i]
            val label = LABELS[i]
            val row = inflater.inflate(R.layout.sort_row, list, false) as TextView
            row.text = (if (value == current) "✓  " else "     ") + label
            row.setTextColor(if (value == current) primary else normal)
            row.setOnClickListener {
                ThemeManager.prefs(ctx).edit().putString(PrefKeys.SORT_TYPE, value).apply()
                onChanged?.run()
                dialog.dismiss()
            }
            list?.addView(row)
        }
        dialog.show()
    }
}
