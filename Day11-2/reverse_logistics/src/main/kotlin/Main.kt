package dev.perxenic

import java.io.File

fun parseOp(line: String): BranchedOperation {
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

    return BranchedOperation(
        condition,
        operation
    )
}

fun main() {
    val file = File("data.txt")

    val operations = file.readLines().reversed().map(::parseOp)

    var ranges = listOf(OpBound(2026, 2026))

    operations.forEachIndexed { index, operation ->
        ranges = operation.apply(ranges)

        println()
        println(index)
        println(ranges.sumOf(OpBound::size))
    }

    println()
    println(ranges.sumOf(OpBound::size))
}