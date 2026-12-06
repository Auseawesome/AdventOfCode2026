import java.io.File;
import java.io.FileNotFoundException;
import java.util.Arrays;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Scanner;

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

        int[] importantTiles = new int[3];

        // Set first tile in grid as the one with 2 connections
        var firstTile = connections.keySet().stream().filter(key -> connections.get(key).size() == 2).findAny();
        if (firstTile.isEmpty()) {
            System.out.println("No corner tiles exist!");
            return;
        }
        grid[0][0] = firstTile.get();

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
            grid[x][0] = presentTile;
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
                grid[x][y] = presentTile;
            }
        }
    }

    void addToGrid(int[][] grid, int[] importantTiles, int x, int y, int tile) {
        grid[x][y] = tile;
        if (tile < 4) {
        }
    }
}
