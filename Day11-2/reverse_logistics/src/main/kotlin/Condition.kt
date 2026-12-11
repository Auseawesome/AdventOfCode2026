package dev.perxenic

abstract class Condition {
    abstract fun check(acc: Long): Boolean

    data class LessThan(val num: Long): Condition() {
        override fun check(acc: Long): Boolean = acc < num
    }

    data class GreaterThan(val num: Long): Condition() {
        override fun check(acc: Long): Boolean = acc > num
    }
}