package dev.perxenic

import java.awt.Point

abstract class LocationProvider
{
    String self

    abstract Point GetLocation()

    static class BetweenProvider extends LocationProvider
    {
        String a, b

        BetweenProvider(String self, String a, String b)
        {
            this.self = self
            this.a = a
            this.b = b
        }

        @Override
        Point GetLocation() {
            var aLoc = LocationDict.getLocation(a, self)
            var bLoc = LocationDict.getLocation(b, self)

            return new Point(
                    (aLoc.x as int + bLoc.x as int).intdiv(2) as int,
                    (aLoc.y as int + bLoc.y as int).intdiv(2) as int
            )
        }
    }

    static class AfterProvider extends LocationProvider
    {
        String a, b

        AfterProvider(String self, String a, String b)
        {
            this.self = self
            this.a = a
            this.b = b
        }

        @Override
        Point GetLocation() {
            var aLoc = LocationDict.getLocation(a, self)
            var bLoc = LocationDict.getLocation(b, self)

            return new Point(2 * aLoc.x as int - bLoc.x as int, 2 * aLoc.y as int - bLoc.y as int)
        }
    }

    static class RelativeProvider extends LocationProvider
    {
        String from
        Point translation

        RelativeProvider(String self, String from, Point translation)
        {
            this.self = self
            this.from = from
            this.translation = translation
        }

        @Override
        Point GetLocation() {
            var loc = new Point(LocationDict.getLocation(from, self))
            loc.translate(translation.x as int, translation.y as int)

            return loc
        }
    }
}