package dev.perxenic

import kotlin.math.*

data class OpBound(val lower: Long, val upper: Long) {
    fun overlaps(other: OpBound): Boolean {
        return lower <= other.upper + 1 && other.lower <= upper + 1
    }

    fun combine(other: OpBound): OpBound {
        return OpBound(min(lower, other.lower), max(upper, other.upper))
    }

    fun contains(value: Long): Boolean {
        return value in lower..upper
    }

    fun combineToList(bounds: List<OpBound>): List<OpBound> {
        var combined = this

        val newList = bounds.filter { bound ->
            if (combined.overlaps(bound)) {
                combined = combined.combine(bound)
                return@filter false
            }

            return@filter true
        }.toMutableList()

        newList.add(combined)

        return newList
    }

    fun size(): Long {
        return upper - lower + 1
    }
}