# Day 02 - Set 03 - Task 03

## Logistics Network Routing using BFS and DFS

### Program

```java
package com.hexaware;

import java.util.*;

public class LogisticsNetwork {

    static Map<String, List<String>> graph = new LinkedHashMap<>();

    public static void addRoute(String from, String to) {

        graph.putIfAbsent(from, new ArrayList<>());
        graph.putIfAbsent(to, new ArrayList<>());

        graph.get(from).add(to);
        graph.get(to).add(from);
    }

    public static void bfs(String start, String end) {

        Queue<String> queue = new LinkedList<>();
        Set<String> visited = new HashSet<>();
        Map<String, String> parent = new HashMap<>();

        queue.add(start);
        visited.add(start);

        while (!queue.isEmpty()) {

            String current = queue.poll();

            if (current.equals(end)) {

                List<String> path = new ArrayList<>();

                while (current != null) {
                    path.add(current);
                    current = parent.get(current);
                }

                Collections.reverse(path);

                System.out.println("Shortest Route: " + path);
                System.out.println("Total Hops: " + (path.size() - 1));

                return;
            }

            for (String next : graph.get(current)) {

                if (!visited.contains(next)) {
                    visited.add(next);
                    parent.put(next, current);
                    queue.add(next);
                }
            }
        }

        System.out.println("No route found");
    }

    public static void dfs(String current, Set<String> visited) {

        visited.add(current);

        System.out.print(current + " ");

        for (String next : graph.get(current)) {

            if (!visited.contains(next)) {
                dfs(next, visited);
            }
        }
    }

    public static void main(String[] args) {

        addRoute("DEL", "JAI");
        addRoute("DEL", "LKO");
        addRoute("JAI", "AMD");
        addRoute("LKO", "KOL");
        addRoute("AMD", "MUM");
        addRoute("MUM", "PUN");
        addRoute("PUN", "HYD");
        addRoute("HYD", "BLR");
        addRoute("BLR", "CBE");
        addRoute("MUM", "BLR");

        bfs("DEL", "CBE");

        System.out.println("Reachable Hubs from DEL:");

        dfs("DEL", new HashSet<>());
    }
}
```

### Adjacency List

| Hub | Connected Hubs |
|---|---|
| DEL | JAI, LKO |
| JAI | DEL, AMD |
| LKO | DEL, KOL |
| AMD | JAI, MUM |
| KOL | LKO |
| MUM | AMD, PUN, BLR |
| PUN | MUM, HYD |
| HYD | PUN, BLR |
| BLR | HYD, CBE, MUM |
| CBE | BLR |

### Output

```text
Shortest Route: [DEL, JAI, AMD, MUM, BLR, CBE]
Total Hops: 5
Reachable Hubs from DEL:
DEL JAI AMD MUM PUN HYD BLR CBE LKO KOL
```

### Explanation

I used an adjacency list because each hub connects
to only a few other hubs.

BFS explores nearby hubs first, making it suitable
for finding the route with the fewest hops.

DFS explores each connected branch recursively
to identify every reachable hub from the depot.

A HashSet prevents visiting the same hub repeatedly.

### Complexity

| Algorithm | Time | Auxiliary Space |
|---|---|---|
| BFS | O(V + E) | O(V) |
| DFS | O(V + E) | O(V) |

- Graph Storage: O(V + E)
- V = Number of hubs
- E = Number of routes
