package dev.perxenic

import java.io.File

fun main() {
    val file = File("data.txt")

    println(file.readText())
}