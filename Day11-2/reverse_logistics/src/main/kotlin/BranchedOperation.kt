package dev.perxenic

data class BranchedOperation(val condition: Condition, val operation: Operation) {
    fun apply(acc: Long): Long = if (condition.check(acc))
        operation.apply(acc)
    else
        acc

    fun applyBackwards(acc: Long): Set<Long> {
        val previous = operation.applyBackwards(acc)

        if (!condition.check(acc))
        {
            if (condition.check(previous)) {
                return setOf(acc, previous)
            }

            return setOf(acc)
        }

        if (condition.check(previous)) {
            return setOf(previous)
        }

        return emptySet()
    }
}