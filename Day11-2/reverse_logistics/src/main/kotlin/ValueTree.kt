package dev.perxenic

abstract class ValueTree {
    abstract fun operateOn(operation: Operation): ValueTree

    abstract fun operateBack(operation: Operation): ValueTree

    abstract fun operateBranch(operation: BranchedOperation): ValueTree

    abstract fun backBranch(operation: BranchedOperation): ValueTree

    abstract fun calcTotal() : Int

    class Bare : ValueTree() {
        override fun operateOn(operation: Operation): ValueTree = this

        override fun operateBack(operation: Operation): ValueTree = this

        override fun operateBranch(operation: BranchedOperation): ValueTree = this

        override fun backBranch(operation: BranchedOperation): ValueTree = this

        override fun toString(): String = "Bare"

        override fun calcTotal(): Int = 0
    }

    data class Leaf(val value: Int) : ValueTree() {
        override fun operateOn(operation: Operation): ValueTree {
            return Leaf(operation.apply(value))
        }

        override fun operateBack(operation: Operation): ValueTree {
            return Leaf(operation.applyBackwards(value))
        }

        override fun operateBranch(operation: BranchedOperation): ValueTree {
            return Leaf(operation.apply(value))
        }

        override fun backBranch(operation: BranchedOperation): ValueTree {
            return operation.applyBackwards(value)
        }

        override fun calcTotal(): Int = 1

        override fun toString(): String = "{$value}"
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
                left.operateBack(operation),
                right.operateBack(operation)
            )
        }

        override fun operateBranch(operation: BranchedOperation): ValueTree {
            return Branch(
                left.operateBranch(operation),
                right.operateBranch(operation)
            )
        }

        override fun backBranch(operation: BranchedOperation): ValueTree {
            return Branch(
                left.backBranch(operation),
                right.backBranch(operation)
            )
        }

        override fun calcTotal(): Int = left.calcTotal() + right.calcTotal()

        override fun toString(): String = "( $left | $right )"
    }
}