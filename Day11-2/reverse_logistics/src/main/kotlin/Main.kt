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

        potentialValues = potentialValues.operateBack(operation)

        println(words)
        println(potentialValues)
    }
}