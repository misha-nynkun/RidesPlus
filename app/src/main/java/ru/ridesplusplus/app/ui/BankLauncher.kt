package ru.ridesplusplus.app.ui

import android.app.Dialog
import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.content.Intent
import android.content.pm.ResolveInfo
import android.graphics.Color
import android.graphics.drawable.ColorDrawable
import android.view.LayoutInflater
import android.view.View
import android.view.WindowManager
import android.widget.LinearLayout
import android.widget.TextView
import android.widget.Toast
import ru.ridesplusplus.app.R
import ru.ridesplusplus.app.core.Formats
import ru.ridesplusplus.app.data.CardInfo

/** Копирует номер карты и предлагает установленные банковские приложения. */
object BankLauncher {
    private val KNOWN_PACKAGES = setOf(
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
        "com.yandex.bank",
    )

    private val LABEL_MARKERS = arrayOf(
        "банк", "bank", "сбер", "тинькофф", "tinkoff", "альфа", "alfa",
        "втб", "vtb", "газпромбанк", "raiffeisen", "райф", "росбанк",
        "совком", "открытие", "мтс банк", "псб", "уралсиб", "ак барс",
        "хоум кредит", "ozon bank", "яндекс банк",
    )

    fun bindInfoTab(root: View?, card: CardInfo) {
        if (root == null) return
        val button = root.findViewById<View>(R.id.btnTopUpBank) ?: return
        if (card.number.length < 10) {
            button.setOnClickListener {
                Toast.makeText(it.context, "Номер карты не прочитан", Toast.LENGTH_SHORT).show()
            }
            return
        }
        button.setOnClickListener { confirm(it.context, card.number, card.name) }
    }

    private fun confirm(ctx: Context, number: String, cardName: String) {
        val dialog = createDialog(ctx) ?: return
        val name = if (cardName.isEmpty()) "Подорожник" else cardName
        dialog.findViewById<TextView>(R.id.dialogTitle)?.text = "Пополнить «$name»"
        dialog.findViewById<TextView>(R.id.dialogMessage)?.text =
            "Номер карты:\n${Formats.prettyNumber(number)}\n\n" +
                "Сначала скопируем номер, затем откроем банк. Вставьте номер в поле пополнения."
        dialog.findViewById<TextView>(R.id.dialogPositive)?.text = "Скопировать и открыть"
        dialog.findViewById<View>(R.id.dialogNegative)?.setOnClickListener { dialog.dismiss() }
        dialog.findViewById<View>(R.id.dialogPositive)?.setOnClickListener {
            dialog.dismiss()
            copy(ctx, number)
            chooser(ctx)
        }
        dialog.show()
    }

    private fun chooser(ctx: Context) {
        val banks = installedBanks(ctx)
        val dialog = createDialog(ctx) ?: return
        val message = dialog.findViewById<TextView>(R.id.dialogMessage)
        val list = dialog.findViewById<LinearLayout>(R.id.dialogList)
        val scroll = dialog.findViewById<View>(R.id.dialogListScroll)
        val positive = dialog.findViewById<View>(R.id.dialogPositive)
        val negative = dialog.findViewById<TextView>(R.id.dialogNegative)
        negative?.setOnClickListener { dialog.dismiss() }
        if (banks.isEmpty()) {
            dialog.findViewById<TextView>(R.id.dialogTitle)?.text = "Банк не найден"
            message?.text = "Номер скопирован. Откройте приложение банка вручную" +
                " и вставьте номер карты в поле пополнения."
            negative?.text = "ОК"
            positive?.visibility = View.GONE
        } else {
            dialog.findViewById<TextView>(R.id.dialogTitle)?.text = "Открыть банк"
            message?.text = "Выберите приложение, в котором хотите пополнить карту:"
            positive?.visibility = View.GONE
            if (scroll != null) {
                scroll.visibility = View.VISIBLE
                val density = ctx.resources.displayMetrics.density
                val maxHeight = (300 * density).toInt()
                val rowHeight = (56 * density).toInt()
                scroll.layoutParams?.height = minOf(maxHeight, rowHeight * banks.size)
                scroll.requestLayout()
            }
            val inflater = LayoutInflater.from(ctx)
            for (bank in banks) {
                val row = inflater.inflate(R.layout.bank_row, list, false)
                if (row is TextView) row.text = bank.label
                row.setOnClickListener {
                    dialog.dismiss()
                    openBank(ctx, bank.packageName)
                }
                list?.addView(row)
            }
        }
        dialog.show()
    }

    private fun createDialog(ctx: Context): Dialog? {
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
        return dialog
    }

    private fun openBank(ctx: Context, packageName: String) {
        try {
            val launch = ctx.packageManager.getLaunchIntentForPackage(packageName)
            if (launch == null) {
                Toast.makeText(ctx, "Не удалось открыть банк", Toast.LENGTH_SHORT).show()
                return
            }
            if (ctx !is android.app.Activity) launch.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            ctx.startActivity(launch)
        } catch (_: Throwable) {
            Toast.makeText(ctx, "Не удалось открыть банк", Toast.LENGTH_SHORT).show()
        }
    }

    private fun copy(ctx: Context, number: String) {
        try {
            val cm = ctx.getSystemService(Context.CLIPBOARD_SERVICE) as? ClipboardManager
            cm?.setPrimaryClip(ClipData.newPlainText("Подорожник", number))
            Toast.makeText(ctx, "Номер карты скопирован", Toast.LENGTH_SHORT).show()
        } catch (_: Throwable) {
        }
    }

    private fun installedBanks(ctx: Context): List<BankApp> {
        val pm = ctx.packageManager
        val result = ArrayList<BankApp>()
        val seen = HashSet<String>()
        try {
            val main = Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_LAUNCHER)
            val apps: List<ResolveInfo> = pm.queryIntentActivities(main, 0)
            for (info in apps) {
                val activityInfo = info.activityInfo ?: continue
                val pkg = activityInfo.packageName ?: continue
                if (pkg == ctx.packageName || seen.contains(pkg)) continue
                val label = try {
                    info.loadLabel(pm).toString()
                } catch (_: Throwable) {
                    pkg
                }
                if (KNOWN_PACKAGES.contains(pkg) || looksLikeBank(label)) {
                    seen.add(pkg)
                    result.add(BankApp(label, pkg))
                }
            }
        } catch (_: Throwable) {
        }
        result.sortWith(compareBy(String.CASE_INSENSITIVE_ORDER) { it.label })
        return result
    }

    private fun looksLikeBank(label: String?): Boolean {
        if (label == null) return false
        val lower = label.lowercase()
        return LABEL_MARKERS.any { lower.contains(it) }
    }

    private data class BankApp(val label: String, val packageName: String)
}
