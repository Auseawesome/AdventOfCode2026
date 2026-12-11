package dev.perxenic

import java.io.File

fun main() {
    val file = File("data.txt")

    val lines = file.readLines().reversed()

    val potentialValues = ArrayList<Int>()

    potentialValues.add(2026)

    lines.forEach { line ->
        val words = line.split(" ")

        val operation = if (words[3] == "+")
            Operation.Add(words[4].toInt())
        else
            Operation.Sub(words[2].toInt())

        println(words)
        println(operation)
    }
}