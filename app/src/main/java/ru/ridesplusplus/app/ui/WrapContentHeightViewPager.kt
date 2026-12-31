package ru.ridesplusplus.app.ui

import android.content.Context
import android.util.AttributeSet
import androidx.viewpager.widget.ViewPager

/** ViewPager, высота которого подстраивается под текущую страницу. */
class WrapContentHeightViewPager @JvmOverloads constructor(
    context: Context,
    attrs: AttributeSet? = null,
) : ViewPager(context, attrs) {
    override fun onMeasure(widthMeasureSpec: Int, heightMeasureSpec: Int) {
        super.onMeasure(widthMeasureSpec, heightMeasureSpec)
        val page = (adapter as? CardPagerAdapter)?.viewAt(currentItem)
        if (page != null) {
            page.measure(
                widthMeasureSpec,
                MeasureSpec.makeMeasureSpec(0, MeasureSpec.UNSPECIFIED),
            )
            val height = page.measuredHeight
            super.onMeasure(
                widthMeasureSpec,
                MeasureSpec.makeMeasureSpec(maxOf(0, height), MeasureSpec.EXACTLY),
            )
        }
    }
}
