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
    val opSize = operations.size

    var possibilities = 0

    fun calcPossibilities(num: Long, line: Int) {
        if (line >= opSize) {
            possibilities++
            if (possibilities % 1000000 == 0) {
                println(possibilities)
            }
            return
        }

        operations[line].applyBackwards(num).forEach {pos -> calcPossibilities(pos, line + 1)}
    }

    println()
    println(calcPossibilities(2026, 0))
}