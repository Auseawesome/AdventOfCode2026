package dev.perxenic

abstract class Operation {
    abstract fun apply(acc: Long): Long

    abstract fun applyBackwards(acc: Long): Long

    data class Add(val amount: Long): Operation() {
        override fun apply(acc: Long): Long = acc + amount

        override fun applyBackwards(acc: Long): Long = acc - amount
    }

    data class Sub(val amount: Long): Operation() {
        override fun apply(acc: Long): Long = amount - acc

        override fun applyBackwards(acc: Long): Long = amount - acc
    }
}