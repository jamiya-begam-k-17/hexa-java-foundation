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
            System.out.println("BFS pass: visiting " + current);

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

                System.out.println("  Check route " + current +
                                   " -> " + next);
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

        System.out.println("DFS pass: visiting " + current);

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
BFS pass: visiting DEL
  Check route DEL -> JAI
  Check route DEL -> LKO
BFS pass: visiting JAI
  Check route JAI -> DEL
  Check route JAI -> AMD
BFS pass: visiting LKO
  Check route LKO -> DEL
  Check route LKO -> KOL
BFS pass: visiting AMD
  Check route AMD -> JAI
  Check route AMD -> MUM
BFS pass: visiting KOL
  Check route KOL -> LKO
BFS pass: visiting MUM
  Check route MUM -> AMD
  Check route MUM -> PUN
  Check route MUM -> BLR
BFS pass: visiting PUN
  Check route PUN -> MUM
  Check route PUN -> HYD
BFS pass: visiting BLR
  Check route BLR -> HYD
  Check route BLR -> CBE
  Check route BLR -> MUM
BFS pass: visiting HYD
  Check route HYD -> PUN
  Check route HYD -> BLR
BFS pass: visiting CBE
Shortest Route: [DEL, JAI, AMD, MUM, BLR, CBE]
Total Hops: 5
Reachable Hubs from DEL:
DFS pass: visiting DEL
DFS pass: visiting JAI
DFS pass: visiting AMD
DFS pass: visiting MUM
DFS pass: visiting PUN
DFS pass: visiting HYD
DFS pass: visiting BLR
DFS pass: visiting CBE
DFS pass: visiting LKO
DFS pass: visiting KOL
```

### Explanation

The adjacency list stores each hub's direct neighbors. BFS checks
nearby hubs before more distant ones, so the first path to the
destination has the fewest hops. DFS follows one branch at a time
and reports each reachable hub. The visited set prevents revisits;
the trace shows what each pass processes.

### Complexity

| Algorithm | Time | Auxiliary Space |
|---|---|---|
| BFS | O(V + E) | O(V) |
| DFS | O(V + E) | O(V) |

- Graph Storage: O(V + E)
- V = Number of hubs
- E = Number of routes

BFS and DFS each inspect vertices and edges at most once, so both
take O(V+E) time and O(V) extra space. This is optimal when finding
the shortest unweighted route or listing all reachable hubs may
require checking the entire network. DFS recursion can use O(V)
stack space in the worst case.
