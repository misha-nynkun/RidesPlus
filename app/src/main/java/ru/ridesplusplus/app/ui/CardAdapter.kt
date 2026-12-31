package ru.ridesplusplus.app.ui

import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.TextView
import androidx.recyclerview.widget.DiffUtil
import androidx.recyclerview.widget.RecyclerView
import ru.ridesplusplus.app.R
import ru.ridesplusplus.app.core.Formats
import ru.ridesplusplus.app.data.CardInfo

class CardAdapter(
    private val onClick: (CardInfo) -> Unit,
    private val onLongClick: (CardInfo, Int, View) -> Unit,
) : RecyclerView.Adapter<CardAdapter.Holder>() {

    private val items = ArrayList<CardInfo>()

    fun submit(newItems: List<CardInfo>) {
        val old = ArrayList(items)
        val diff = DiffUtil.calculateDiff(object : DiffUtil.Callback() {
            override fun getOldListSize(): Int = old.size
            override fun getNewListSize(): Int = newItems.size
            override fun areItemsTheSame(oldPos: Int, newPos: Int): Boolean =
                old[oldPos].number == newItems[newPos].number
            override fun areContentsTheSame(oldPos: Int, newPos: Int): Boolean =
                old[oldPos] == newItems[newPos]
        })
        items.clear()
        items.addAll(newItems)
        diff.dispatchUpdatesTo(this)
    }

    fun removeAt(position: Int): CardInfo? {
        if (position !in items.indices) return null
        val removed = items.removeAt(position)
        notifyItemRemoved(position)
        return removed
    }

    fun cardAt(position: Int): CardInfo? = items.getOrNull(position)

    fun positionOf(card: CardInfo): Int = items.indexOfFirst { it.number == card.number }

    fun isEmpty(): Boolean = items.isEmpty()

    override fun getItemCount(): Int = items.size

    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): Holder {
        val view = LayoutInflater.from(parent.context).inflate(R.layout.cards_item, parent, false)
        return Holder(view)
    }

    override fun onBindViewHolder(holder: Holder, position: Int) {
        val card = items[position]
        holder.bind(card)
        holder.itemView.setOnClickListener { onClick(card) }
        holder.itemView.setOnLongClickListener { view ->
            onLongClick(card, holder.bindingAdapterPosition, view)
            true
        }
    }

    class Holder(itemView: View) : RecyclerView.ViewHolder(itemView) {
        private val tvLogo: TextView = itemView.findViewById(R.id.tvLogo)
        private val tvName: TextView = itemView.findViewById(R.id.tvName)
        private val tvResource: TextView = itemView.findViewById(R.id.tvResource)
        private val tvDate: TextView = itemView.findViewById(R.id.tvDate)

        fun bind(card: CardInfo) {
            val first = if (card.name.isNotEmpty()) card.name.substring(0, 1) else "R"
            val logoRes = when (card.type) {
                CardInfo.TYPE_PLANTAIN -> R.drawable.background_round_plantain
                CardInfo.TYPE_TWO_CITY -> R.drawable.background_round_two_city
                else -> R.drawable.background_round_bsk
            }
            tvLogo.setBackgroundResource(logoRes)
            tvLogo.text = first
            tvName.text = card.name
            tvResource.text = when (card.type) {
                CardInfo.TYPE_PLANTAIN -> Formats.money(card.resource)
                CardInfo.TYPE_TWO_CITY ->
                    Formats.money(card.resource) + " • " + Formats.money(card.troykaResource)
                CardInfo.TYPE_BSK -> {
                    var text = Formats.daysWithWord(
                        Formats.daysLeft(card.bskStart, card.bskEnd),
                    )
                    if (card.bskNextStart != 0L && card.bskNextEnd != 0L) {
                        text += " + " + Formats.daysWithWord(
                            Formats.daysLeft(card.bskNextStart, card.bskNextEnd),
                        )
                    }
                    text
                }
                else -> ""
            }
            tvDate.text = Formats.relative(itemView.context, card.date)
        }
    }
}
