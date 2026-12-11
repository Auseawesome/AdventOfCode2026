package dev.perxenic

import java.io.File

fun main() {
    val file = File("data.txt")

    val lines = file.readLines().reversed()

    var potentialValues: HashSet<Long> = HashSet(1024 * 1024 * 1024)
    potentialValues.add(2026)

    lines.forEach { line ->
        val words = line.split(" ")

        val operation = if (words[3] == "+")
            Operation.Add(words[4].toLong())
        else
            Operation.Sub(words[2].toLong())

        val condition = if (words.size == 5)
            Condition.Always()
        else if (words[7] == "<")
            Condition.LessThan(words[8].toLong())
        else
            Condition.GreaterThan(words[8].toLong())

        val branchedOp = BranchedOperation(
            condition,
            operation
        )

        potentialValues = potentialValues.flatMap(branchedOp::applyBackwards).toHashSet()
    }

    println(potentialValues.size)
}