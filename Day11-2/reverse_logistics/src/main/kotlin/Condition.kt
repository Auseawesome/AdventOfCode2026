package dev.perxenic

abstract class Condition {
    abstract fun check(acc: Long): Boolean

    abstract fun matchDegree(bound: OpBound): MatchDegree

    abstract fun matches(bound: OpBound): OpBound

    abstract fun fails(bound: OpBound): OpBound

    class Always : Condition() {
        override fun check(acc: Long): Boolean = true

        override fun matchDegree(bound: OpBound): MatchDegree = MatchDegree.All

        override fun matches(bound: OpBound): OpBound = bound

        override fun fails(bound: OpBound): Nothing = throw Error("Always never fails")
    }

    data class LessThan(val num: Long): Condition() {
        override fun check(acc: Long): Boolean = acc < num

        override fun matchDegree(bound: OpBound): MatchDegree = if (bound.contains(num))
            if (bound.lower == bound.upper) MatchDegree.None
            else MatchDegree.Some
        else if (num < bound.lower)
            MatchDegree.None
        else
            MatchDegree.All

        override fun matches(bound: OpBound) = OpBound(
            bound.lower,
            num - 1
        )

        override fun fails(bound: OpBound) = OpBound(
            num,
            bound.upper
        )
    }

    data class GreaterThan(val num: Long): Condition() {
        override fun check(acc: Long): Boolean = acc > num

        override fun matchDegree(bound: OpBound): MatchDegree = if (bound.contains(num))
            if (bound.lower == bound.upper) MatchDegree.None
            else MatchDegree.Some
        else if (num < bound.lower)
            MatchDegree.All
        else
            MatchDegree.None

        override fun matches(bound: OpBound) = OpBound(
            num + 1,
            bound.upper
        )

        override fun fails(bound: OpBound) = OpBound(
            bound.lower,
            num
        )
    }
}