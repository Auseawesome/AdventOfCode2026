package dev.perxenic

abstract class Operation {
    abstract fun apply(bound: OpBound): OpBound

    data class Add(val amount: Long): Operation() {
        override fun apply(bound: OpBound): OpBound = OpBound(bound.lower - amount, bound.upper - amount)
    }

    data class Sub(val amount: Long): Operation() {
        override fun apply(bound: OpBound): OpBound = OpBound(amount - bound.upper, amount - bound.lower)
    }
}