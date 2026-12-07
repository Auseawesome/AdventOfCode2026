package dev.perxenic

import java.awt.Point

static void main(String[] args) {
    new File("../../../../../data.txt").eachLine {line ->
        LocationDict.parseLocation(line)
    }

    println LocationDict.unsolvedLocations.size()
    PruneBridges()
    println LocationDict.unsolvedLocations.size()
    BruteForce()
    println LocationDict.unsolvedLocations.size()
}

//TODO: Implement variant of this but to prune between bridges
static void PruneBridges() {
    var lastRemaining = -1
    while (lastRemaining != LocationDict.unsolvedLocations.size())
    {
        lastRemaining = LocationDict.unsolvedLocations.size()
        var opBridge = LocationDict.unsolvedLocations.keySet().stream().filter { node ->
            if (node == "X")
            {
                return false
            }
            var paths = LocationDict.unsolvedLocations[node]
            paths.size() == 2 && paths.stream().allMatch { provider ->
                provider instanceof LocationProvider.RelativeProvider
            }
        }.findFirst()

        if (opBridge.isEmpty()) {
            break
        }

        var bridge = opBridge.get()

        var connections = LocationDict.unsolvedLocations[bridge].toList()
        var a = connections[0] as LocationProvider.RelativeProvider
        var aNode = a.from
        var b = connections[1] as LocationProvider.RelativeProvider
        var bNode = b.from

        var aPaths = LocationDict.unsolvedLocations[aNode]
        aPaths.removeIf(provider -> {
            provider instanceof LocationProvider.RelativeProvider relProv && relProv.from == bridge
        })
        var bPaths = LocationDict.unsolvedLocations[bNode]
        bPaths.removeIf(provider -> {
            provider instanceof LocationProvider.RelativeProvider relProv && relProv.from == bridge
        })

        aPaths.add(new LocationProvider.RelativeProvider(aNode, bNode, new Point(
                (b.translation.x - a.translation.x) as int,
                (b.translation.y - a.translation.y) as int
        )))

        bPaths.add(new LocationProvider.RelativeProvider(bNode, aNode, new Point(
                (a.translation.x - b.translation.x) as int,
                (a.translation.y - b.translation.y) as int
        )))

        LocationDict.unsolvedLocations.remove(bridge)
    }
}

static void BruteForce() {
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