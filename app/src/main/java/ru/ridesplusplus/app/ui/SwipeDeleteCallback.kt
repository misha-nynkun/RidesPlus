package ru.ridesplusplus.app.ui

import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import android.graphics.RectF
import android.graphics.drawable.Drawable
import android.view.View
import androidx.core.content.ContextCompat
import androidx.recyclerview.widget.ItemTouchHelper
import androidx.recyclerview.widget.RecyclerView
import ru.ridesplusplus.app.R

/**
 * Свайп карты справа налево. При полном свайпе вызывается onSwiped — экран
 * показывает подтверждение удаления; при отмене элемент возвращается на место.
 */
class SwipeDeleteCallback(
    private val onSwiped: (position: Int, holder: RecyclerView.ViewHolder) -> Unit,
) : ItemTouchHelper.SimpleCallback(0, ItemTouchHelper.LEFT) {

    private val bgPaint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
        color = Color.parseColor("#B3261E")
        style = Paint.Style.FILL
    }
    private val textPaint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
        color = Color.WHITE
        typeface = android.graphics.Typeface.DEFAULT_BOLD
        textAlign = Paint.Align.RIGHT
    }

    override fun onMove(
        recyclerView: RecyclerView,
        viewHolder: RecyclerView.ViewHolder,
        target: RecyclerView.ViewHolder,
    ): Boolean = false

    override fun onSwiped(viewHolder: RecyclerView.ViewHolder, direction: Int) {
        onSwiped(viewHolder.bindingAdapterPosition, viewHolder)
    }

    override fun onChildDraw(
        c: Canvas,
        recyclerView: RecyclerView,
        viewHolder: RecyclerView.ViewHolder,
        dX: Float,
        dY: Float,
        actionState: Int,
        isCurrentlyActive: Boolean,
    ) {
        val item = viewHolder.itemView
        if (dX < 0f) {
            val density = item.resources.displayMetrics.density
            val radius = 26f * density
            val rect = RectF(
                item.left.toFloat(),
                item.top.toFloat(),
                item.right.toFloat(),
                item.bottom.toFloat(),
            )
            c.drawRoundRect(rect, radius, radius, bgPaint)

            val drawable: Drawable? = ContextCompat.getDrawable(item.context, R.drawable.ic_android_delete)
            val iconSize = (24f * density).toInt()
            val iconRight = item.right - (20f * density).toInt()
            val centerY = item.top + item.height / 2
            drawable?.let {
                val iconLeft = iconRight - iconSize
                it.setBounds(iconLeft, centerY - iconSize / 2, iconRight, centerY + iconSize / 2)
                it.setTint(Color.WHITE)
                it.draw(c)
            }
            textPaint.textSize = 14f * density
            val alpha = ((-dX) / (item.width.coerceAtLeast(1)) * 1.6f).coerceIn(0f, 1f)
            textPaint.alpha = (alpha * 255).toInt()
            val baseline = centerY - (textPaint.descent() + textPaint.ascent()) / 2f
            c.drawText("Удалить", (iconRight - iconSize - 10f * density), baseline, textPaint)
        }
        super.onChildDraw(c, recyclerView, viewHolder, dX, dY, actionState, isCurrentlyActive)
    }
}
