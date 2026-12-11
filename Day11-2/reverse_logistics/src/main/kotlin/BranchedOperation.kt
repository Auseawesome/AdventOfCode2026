package dev.perxenic

import java.util.Optional

data class BranchedOperation(val condition: Condition, val operation: Operation) {
    fun apply(acc: Int): Int = if (condition.check(acc))
        operation.apply(acc)
    else
        acc

    fun applyBackwards(acc: Int): ValueTree {
        val previous = operation.applyBackwards(acc)

        val accLeaf = ValueTree.Leaf(acc)
        val prevLeaf = ValueTree.Leaf(previous)

        if (!condition.check(acc))
        {
            if (condition.check(previous)) {
                return ValueTree.Branch(
                    accLeaf,
                    prevLeaf
                )
            }

            return accLeaf
        }

        if (condition.check(previous)) {
            return prevLeaf
        }

        return ValueTree.Bare()
    }
}