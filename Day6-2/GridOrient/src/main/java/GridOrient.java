import java.io.File;
import java.io.FileNotFoundException;
import java.util.*;
import javax.vecmath.Vector2d;

public class GridOrient {
    public static void main(String[] args) {
        HashMap<Integer, HashSet<Integer>> connections = HashMap.newHashMap(4096);

        File dataFile = new File("data.txt");

        try (Scanner dataReader = new Scanner(dataFile)) {
            while (dataReader.hasNextLine()) {
                String[] line = dataReader.nextLine().split("-");
                int from = Integer.parseInt(line[0]);
                HashSet<Integer> fromConnections = connections.getOrDefault(from, HashSet.newHashSet(4));
                connections.putIfAbsent(from, fromConnections);

                Arrays.stream(line[1].split(",")).forEach(toStr -> {
                    int to = Integer.parseInt(toStr);
                    fromConnections.add(to);
                    HashSet<Integer> toConnections = connections.getOrDefault(to, HashSet.newHashSet(4));
                    connections.putIfAbsent(to, toConnections);

                    toConnections.add(from);
                });
            }
        } catch (FileNotFoundException e) {
            System.out.println("Data file not found!");
        }

        int gridSize = (int) Math.sqrt(connections.size());
        int[][] grid = new int[gridSize][gridSize];

        Vector2d[] importantTiles = new Vector2d[4];
        Vector2d[] desiredLocation = {
                new Vector2d(47, 30),
                new Vector2d(29, 59),
                new Vector2d(56, 35),
        };

        // Set first tile in grid as the one with 2 connections
        var firstTile = connections.keySet().stream().filter(key -> connections.get(key).size() == 2).findAny();
        if (firstTile.isEmpty()) {
            System.out.println("No corner tiles exist!");
            return;
        }
        addToGrid(grid, importantTiles, 0, 0, firstTile.get());

        for (int x = 1; x < gridSize; x++) {
            var lastTile = grid[x - 1][0];
            var lastConnections = connections.get(lastTile);
            var tile = lastConnections.stream()
                    .filter(potential -> connections.get(potential).size() < 4)
                    .findAny();

            if (tile.isEmpty()) {
                System.out.println("Ran out of starting edge tiles!");
                return;
            }
            var presentTile = tile.get();

            connections.get(presentTile).remove(lastTile);
            lastConnections.remove(presentTile);
            addToGrid(grid, importantTiles, x, 0,  presentTile);
        }
        for (int y = 1; y < gridSize; y++) {
            for (int x = 0; x < gridSize; x++) {
                var upTile = grid[x][y - 1];
                var upConnections = connections.get(upTile);
                // Tile should be last remaining
                var tile = upConnections.stream().findAny();
                if (tile.isEmpty()) {
                    System.out.println("Ran out of connecting tiles!");
                    return;
                }
                var presentTile = tile.get();

                var tileConnections = connections.get(presentTile);
                if (x != 0) {
                    var lastTile = grid[x - 1][y];

                    connections.get(lastTile).remove(presentTile);
                    tileConnections.remove(lastTile);
                }
                upConnections.remove(presentTile);
                tileConnections.remove(upTile);
                addToGrid(grid, importantTiles, x, y,  presentTile);
            }
        }

        var importantCentre = new Vector2d(importantTiles[0]);
        importantCentre.add(importantTiles[1]);
        importantCentre.add(importantTiles[2]);
        importantCentre.scale(1.0/3);

        var desiredCentre = new Vector2d(desiredLocation[0]);
        desiredCentre.add(desiredLocation[1]);
        desiredCentre.add(desiredLocation[2]);
        desiredCentre.scale(1.0/3);

        var toFirst = new Vector2d(importantTiles[0]);
        toFirst.sub(importantCentre);
        var toSecond = new Vector2d(importantTiles[1]);
        toSecond.sub(importantCentre);

        var toNeeded = new Vector2d(importantTiles[3]);
        toNeeded.sub(importantCentre);

        var firstAngle = signedAngle(toFirst);
        var firstToSecond = angleDifference(firstAngle, signedAngle(toSecond));

        var neededAngle = angleDifference(firstAngle, signedAngle(toNeeded));
        var neededLength = toNeeded.length();

        var toFirstPrime = new Vector2d(desiredLocation[0]);
        toFirstPrime.sub(desiredCentre);
        var toSecondPrime = new Vector2d(desiredLocation[1]);
        toSecondPrime.sub(desiredCentre);

        var firstAnglePrime = signedAngle(toFirstPrime);
        var firstToSecondPrime = angleDifference(firstAnglePrime, signedAngle(toSecondPrime));

        var neededAnglePrime = neededAngle * firstToSecond / firstToSecondPrime + firstAnglePrime;

        var neededPos = new Vector2d(
                Math.cos(neededAnglePrime),
                Math.sin(neededAnglePrime)
        );
        neededPos.scale(neededLength);
        neededPos.add(desiredCentre);
        
        System.out.println(neededPos);
    }

    static double signedAngle(Vector2d vec)
    {
        if (vec.x == 0) {
            return Math.PI / 2 * Math.signum(vec.y);
        }
        var angle = Math.atan(vec.y / vec.x);
        if (vec.x < 0) {
            if (vec.y <= 0) {
                return angle - Math.PI;
            }
            return angle + Math.PI;
        }
        return angle;
    }

    static double angleDifference(double from, double to)
    {
        var angle = to - from;
        if (angle > Math.PI) {
            return angle - Math.TAU;
        }
        if (angle < -Math.PI) {
            return angle + Math.TAU;
        }
        return angle;
    }

    static void addToGrid(int[][] grid, Vector2d[] importantTiles, int x, int y, int tile) {
        grid[x][y] = tile;
        if (tile < 4) {
            importantTiles[tile - 1] = new Vector2d(x, y);
        }
        if (tile == 2026) {
            importantTiles[3] = new Vector2d(x, y);
        }
    }
}
