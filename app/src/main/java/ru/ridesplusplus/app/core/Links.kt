package ru.ridesplusplus.app.core

import android.app.Activity
import android.content.ActivityNotFoundException
import android.content.Intent
import android.net.Uri
import android.widget.Toast

object Links {
    const val CHANNEL = "https://t.me/Rides_SPB"
    const val FOURPDA = "https://4pda.to/forum/index.php?showtopic=1131867#entry146552488"
    const val SHRIMP = "https://t.me/ShrimpAgent?start=ref_uGIC7MPF0O"

    fun openTelegram(activity: Activity) = openChannel(activity)

    fun openChannel(activity: Activity) = openUrl(activity, CHANNEL)

    fun openFourpda(activity: Activity) = openUrl(activity, FOURPDA)

    fun openShrimp(activity: Activity) = openUrl(activity, SHRIMP)

    private fun openUrl(activity: Activity?, url: String) {
        if (activity == null) return
        try {
            activity.startActivity(Intent(Intent.ACTION_VIEW, Uri.parse(url)))
        } catch (_: ActivityNotFoundException) {
            Toast.makeText(activity, "Не удалось открыть ссылку", Toast.LENGTH_SHORT).show()
        } catch (_: Throwable) {
            Toast.makeText(activity, "Не удалось открыть ссылку", Toast.LENGTH_SHORT).show()
        }
    }

    fun donate(activity: Activity) = openChannel(activity)
}
