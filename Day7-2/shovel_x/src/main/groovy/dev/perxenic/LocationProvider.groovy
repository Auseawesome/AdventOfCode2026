package dev.perxenic

import java.awt.Point

abstract class LocationProvider
{
    String self

    abstract Point GetLocation(Point[] deps)

    abstract String[] GetDependencies()

    static class BetweenProvider extends LocationProvider
    {
        public String a, b

        BetweenProvider(String self, String a, String b)
        {
            this.self = self
            this.a = a
            this.b = b
        }

        @Override
        Point GetLocation(Point[] deps) {
            var aLoc = deps[0]
            var bLoc = deps[1]

            return new Point(
                    (aLoc.x as int + bLoc.x as int).intdiv(2) as int,
                    (aLoc.y as int + bLoc.y as int).intdiv(2) as int
            )
        }

        @Override
        String[] GetDependencies() {
            return [a, b]
        }

        @Override
        String toString() {
            return "BetweenProvider for ${self} from ${a} & ${b}"
        }
    }

    static class AfterProvider extends LocationProvider
    {
        public String a, b

        AfterProvider(String self, String a, String b)
        {
            this.self = self
            this.a = a
            this.b = b
        }

        @Override
        Point GetLocation(Point[] deps) {
            var aLoc = deps[0]
            var bLoc = deps[1]

            return new Point(2 * aLoc.x as int - bLoc.x as int, 2 * aLoc.y as int - bLoc.y as int)
        }

        @Override
        String[] GetDependencies() {
            return [a, b]
        }

        @Override
        String toString() {
            return "AfterProvider for ${self} from ${a} & ${b}"
        }
    }

    static class RelativeProvider extends LocationProvider
    {
        public String from
        public Point translation

        RelativeProvider(String self, String from, Point translation)
        {
            this.self = self
            this.from = from
            this.translation = translation
        }

        @Override
        Point GetLocation(Point[] deps) {
            var loc = new Point(deps[0])
            loc.translate(translation.x as int, translation.y as int)

            return loc
        }

        @Override
        String[] GetDependencies() {
            return [from]
        }

        @Override
        String toString() {
            return "RelativeProvider for ${self} from ${from} translated ${translation}"
        }
    }
}