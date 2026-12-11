package dev.perxenic

abstract class Operation {
    abstract fun apply(acc: Int): Int

    abstract fun applyBackwards(acc: Int): Int

    data class Add(val amount: Int): Operation() {
        override fun apply(acc: Int): Int = acc + amount

        override fun applyBackwards(acc: Int): Int = acc - amount
    }

    data class Sub(val amount: Int): Operation() {
        override fun apply(acc: Int): Int = amount - acc

        override fun applyBackwards(acc: Int): Int = amount - acc
    }
}