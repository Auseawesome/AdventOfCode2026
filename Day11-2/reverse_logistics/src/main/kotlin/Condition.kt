package dev.perxenic

abstract class Condition {
    abstract fun check(acc: Int): Boolean

    data class LessThan(val num: Int): Condition() {
        override fun check(acc: Int): Boolean = acc < num
    }

    data class GreaterThan(val num: Int): Condition() {
        override fun check(acc: Int): Boolean = acc > num
    }
}