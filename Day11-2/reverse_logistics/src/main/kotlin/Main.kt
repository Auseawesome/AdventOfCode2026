package dev.perxenic

import java.io.File

fun main() {
    val file = File("data.txt")

    val lines = file.readLines().reversed()

    var potentialValues: HashSet<Long> = HashSet(1024 * 1024 * 1024)
    potentialValues.add(2026)

    var times = 0;

    lines.forEach { line ->
        val words = line.split(" ")

        val operation = if (words[3] == "+")
            Operation.Add(words[4].toLong())
        else
            Operation.Sub(words[2].toLong())

        // If there is no if statement, directly apply and continue to next line
        if (words.size == 5) {
            potentialValues = potentialValues.map(operation::applyBackwards).toHashSet()
            return@forEach
        }

        var condition = if (words[7] == "<")
            Condition.LessThan(words[8].toLong())
        else
            Condition.GreaterThan(words[8].toLong())

        var branchedOp = BranchedOperation(
            condition,
            operation
        )

        potentialValues = potentialValues.flatMap(branchedOp::applyBackwards).toHashSet()
    }

    println(potentialValues.size)
}