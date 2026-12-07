package dev.perxenic

static void main(String[] args) {
    new File("../../../../../data.txt").eachLine {line ->
        LocationDict.parseLocation(line)
    }

    var lastRemaining = -1

    // Solve as many possibly in a simple way
    while (LocationDict.unsolvedLocations.size() > 0)
    {
        var canSolve = LocationDict.unsolvedLocations.values().stream().flatMap {paths ->
            paths.stream().filter { provider ->
                provider.GetDependencies().stream().allMatch(LocationDict::isSolved)
            }
        }.toArray(LocationProvider)

        for (final def solvable in canSolve) {
            LocationDict.solve(solvable)
        }

        if (lastRemaining == LocationDict.unsolvedLocations.size())
        {
            break
        }

        lastRemaining = LocationDict.unsolvedLocations.size()
    }
}