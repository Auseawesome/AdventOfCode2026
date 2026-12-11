package dev.perxenic

abstract class ValueTree {
    abstract fun operateOn(operation: Operation): ValueTree

    abstract fun operateBack(operation: Operation): ValueTree

    class Bare() : ValueTree() {
        override fun operateOn(operation: Operation): ValueTree = this

        override fun operateBack(operation: Operation): ValueTree = this
    }

    data class Leaf(val value: Int) : ValueTree() {
        override fun operateOn(operation: Operation): ValueTree {
            return Leaf(operation.apply(value))
        }

        override fun operateBack(operation: Operation): ValueTree {
            return Leaf(operation.applyBackwards(value))
        }
    }

    data class Branch(val left: ValueTree, val right: ValueTree) : ValueTree() {
        override fun operateOn(operation: Operation): ValueTree {
            return Branch(
                left.operateOn(operation),
                right.operateOn(operation)
            )
        }

        override fun operateBack(operation: Operation): ValueTree {
            return Branch(
                left.operateOn(operation),
                right.operateOn(operation)
            )
        }
    }
}