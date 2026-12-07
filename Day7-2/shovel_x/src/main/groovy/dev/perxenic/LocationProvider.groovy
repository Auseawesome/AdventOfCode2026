package dev.perxenic

import java.awt.Point

abstract class LocationProvider
{
    abstract Point GetLocation()

    class BetweenProvider extends LocationProvider
    {
        String a, b

        BetweenProvider(String a, String b)
        {
            this.a = a
            this.b = b
        }

        @Override
        Point GetLocation() {
            var aLoc = LocationDict.getLocation(a)
            var bLoc = LocationDict.getLocation(b)

            return new Point(
                    (aLoc.x as int + bLoc.x as int).intdiv(2) as int,
                    (aLoc.y as int + bLoc.y as int).intdiv(2) as int
            )
        }
    }

    class AfterProvider extends LocationProvider
    {
        String a, b

        AfterProvider(String a, String b)
        {
            this.a = a
            this.b = b
        }

        @Override
        Point GetLocation() {
            var aLoc = LocationDict.getLocation(a)
            var bLoc = LocationDict.getLocation(b)

            return new Point(2 * aLoc.x as int - bLoc.x as int, 2 * aLoc.y as int - bLoc.y as int)
        }
    }

    class RelativeProvider extends LocationProvider
    {
        String from
        Point translation

        RelativeProvider(String from, Point translation)
        {
            this.from = from
            this.translation = translation
        }

        @Override
        Point GetLocation() {
            var loc = new Point(LocationDict.getLocation(from))
            loc.translate(translation.x as int, translation.y as int)

            return loc
        }
    }
}