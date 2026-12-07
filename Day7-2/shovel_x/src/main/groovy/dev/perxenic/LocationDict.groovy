package dev.perxenic

import java.awt.Point

class LocationDict {
    static HashMap<String, Point> solvedLocations = HashMap.newHashMap(1024)
    static HashMap<String, HashSet<LocationProvider>> unsolvedLocations = HashMap.newHashMap(1024)

    static Point getLocation(String string, String from)
    {
        if (solvedLocations.containsKey(string))
        {
            return solvedLocations[string]
        }

        var locProvider = unsolvedLocations[string].stream()
                .filter {provider -> provider.self != from}
                .findAny()

        if (locProvider.isEmpty())
        {
            throw new Error("Cannot find point ${string} from ${from}!")
        }

        return locProvider.get().GetLocation()
    }

    static void AddUnsolvedLocation(String string, LocationProvider provider)
    {
        var locSet = unsolvedLocations.getOrDefault(string, HashSet.newHashSet(2))
        unsolvedLocations.putIfAbsent(string, locSet)

        locSet.add(provider)
    }

    static void parseLocation(String string)
    {
        var words = string.split(" ")
        var id = words[0]

        if (words[2] == "at")
        {
            var coords = words[3].split(",")
            var loc = new Point(coords[0].toInteger(), coords[1].toInteger())

            solvedLocations[id] = loc
            return
        }

        if (words[2] == "between")
        {
            var first = words[3]
            var second = words[5]

            var between = new LocationProvider.BetweenProvider(id, first, second)
            var firstAfter = new LocationProvider.AfterProvider(first, id, second)
            var secondAfter = new LocationProvider.AfterProvider(second, id, first)

            AddUnsolvedLocation(id, between)
            AddUnsolvedLocation(first, firstAfter)
            AddUnsolvedLocation(second, secondAfter)
            return
        }

        var offset = words[2].split(",")
        var from = words[4]
        var offsetPoint = new Point(offset[0].toInteger(), offset[1].toInteger())
        var backwardsOffset = new Point(-offsetPoint.x as int, -offsetPoint.y as int)

        var relative = new LocationProvider.RelativeProvider(id, from, offsetPoint)
        var backwards = new LocationProvider.RelativeProvider(from, id, backwardsOffset)

        AddUnsolvedLocation(id, relative)
        AddUnsolvedLocation(from, backwards)
    }
}
