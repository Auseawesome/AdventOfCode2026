package dev.perxenic

import java.util.Optional

data class BranchedOperation(val condition: Condition, val operation: Operation) {
    fun apply(acc: Int): Int = if (condition.check(acc))
        operation.apply(acc)
    else
        acc

    fun applyBackwards(acc: Int): ValueTree {
        val applied = operation.applyBackwards(acc)

        
    }
}