fun main() {
    fun part1(input: List<String>): Int {
        val map = input.groupingBy { it }.eachCount().entries.sortedByDescending { it.value }
        return Integer.parseInt(map[0].key) * Integer.parseInt(map[1].key) * Integer.parseInt(map[2].key)
    }

    fun part2(input: List<String>): Int {
        val map = input.groupingBy { it }.eachCount().entries.sortedByDescending { it.value }
        return map.takeLast(3).fold(1) { prod, entry -> prod * Integer.parseInt(entry.key) }
    }


// Read the input from the `src/Day01.txt` file.
    val input = readInput("Day01")
    part1(input).println()
    part2(input).println()
}
