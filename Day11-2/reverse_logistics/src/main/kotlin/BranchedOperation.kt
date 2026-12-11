package dev.perxenic

data class BranchedOperation(val condition: Condition, val operation: Operation) {
    fun apply(bounds: List<OpBound>): List<OpBound> {
        if (condition is Condition.Always) return bounds.map(operation::apply)

        var newRange: List<OpBound> = emptyList()

        bounds.forEach { bound ->
            val matchDegree = condition.matchDegree(bound)

            // Failing conditions can be directly added onto possible ranges
            newRange = when (matchDegree) {
                MatchDegree.None -> bound.combineToList(newRange)
                MatchDegree.Some -> condition.fails(bound).combineToList(newRange)
                else -> newRange
            }

            val prevBound = operation.apply(bound)
            val prevMatchDegree = condition.matchDegree(prevBound)

            newRange = when (prevMatchDegree) {
                MatchDegree.All -> prevBound.combineToList(newRange)
                MatchDegree.Some -> condition.matches(prevBound).combineToList(newRange)
                else -> newRange
            }

        }

        return newRange
    }
}