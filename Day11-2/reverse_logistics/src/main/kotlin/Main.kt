package dev.perxenic

import java.io.File

fun main() {
    val file = File("data.txt")

    val lines = file.readLines().reversed()

    var potentialValues: ValueTree = ValueTree.Leaf(2026)

    lines.forEach { line ->
        val words = line.split(" ")

        val operation = if (words[3] == "+")
            Operation.Add(words[4].toInt())
        else
            Operation.Sub(words[2].toInt())

        println(words)
        println(operation)

        // If there is no if statement, directly apply and continue to next line
        if (words.size == 5) {
            potentialValues = potentialValues.operateBack(operation)
            println(potentialValues)
            return@forEach
        }

        var condition = if (words[7] == "<")
            Condition.LessThan(words[8].toInt())
        else
            Condition.GreaterThan(words[8].toInt())

        var branchedOp = BranchedOperation(
            condition,
            operation
        )

        potentialValues = potentialValues.backBranch(branchedOp)
        println(potentialValues)
    }


}