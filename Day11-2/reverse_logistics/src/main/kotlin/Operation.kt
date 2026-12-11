package dev.perxenic

abstract class Operation {
    abstract fun applyBackwards(acc: Long): Long

    data class Add(val amount: Long): Operation() {
        override fun applyBackwards(acc: Long): Long = acc - amount
    }

    data class Sub(val amount: Long): Operation() {
        override fun applyBackwards(acc: Long): Long = amount - acc
    }
}