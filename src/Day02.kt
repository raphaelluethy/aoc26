fun main() {
    val input = readInput("Day02")
    part1(input).println()
    part2(input).println()
}

private const val PUZZLE_KEY = "roygbv"

fun getDistance(from: Char, to: Char, key: String): Int {
    if (from == to) return 6

    val fromIndex = key.indexOf(from)
    val toIndex = key.indexOf(to)

    // wrap around
    return (toIndex + key.length - fromIndex) % key.length
}

fun part1(input: List<String>): Int {
    var distance = 0
    val key = input[0].trim()


    var currentChar = 'r'
    for (char in key.toCharArray()) {
        val dist = getDistance(currentChar, char, PUZZLE_KEY)
        distance += dist
        currentChar = char
    }


    return distance
}

fun part2(input: List<String>): Int {
    var key = input[0].trim()
    var totalDistance = 0
    var currentChar = 'r'

    var charList = key.toCharArray().toMutableList()

    while (charList.isNotEmpty()) {
        val (bestIndex, bestChar) = charList.withIndex()
            .maxBy { (_, char) -> getDistance(currentChar, char, PUZZLE_KEY) }
        totalDistance += getDistance(currentChar, bestChar, PUZZLE_KEY)
        currentChar = bestChar
        charList.removeAt(bestIndex)
    }
    return totalDistance
}
