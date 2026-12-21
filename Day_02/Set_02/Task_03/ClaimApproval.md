# Day 02 - Set 02 - Task 03

## Claim Approval using BFS and DFS

### Program

```java
package com.hexaware;

import java.util.*;

public class ClaimApproval {

    static Map<String, List<String>> graph = new LinkedHashMap<>();

    public static void bfs(String start, String end) {

        if (!graph.containsKey(start) || !graph.containsKey(end)) {
            System.out.println("Invalid approval stage");
            return;
        }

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

                System.out.println("Shortest Path: " + path);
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

        System.out.println("No path found");
    }

    public static boolean dfs(String current,
                              Set<String> visited,
                              Set<String> visiting) {

        if (visiting.contains(current)) {
            return true;
        }

        if (visited.contains(current)) {
            return false;
        }

        visiting.add(current);

        for (String next : graph.get(current)) {

            if (dfs(next, visited, visiting)) {
                return true;
            }
        }

        visiting.remove(current);
        visited.add(current);

        return false;
    }

    public static boolean hasCycle() {

        Set<String> visited = new HashSet<>();
        Set<String> visiting = new HashSet<>();

        for (String stage : graph.keySet()) {

            if (dfs(stage, visited, visiting)) {
                return true;
            }
        }

        return false;
    }

    public static void main(String[] args) {

        graph.put("Registration", Arrays.asList("Assessment"));

        graph.put("Assessment",
                  Arrays.asList("Surveyor", "Settlement"));

        graph.put("Surveyor", Arrays.asList("Settlement"));

        graph.put("Settlement", new ArrayList<>());

        bfs("Registration", "Settlement");

        System.out.println("Loop detected: " + hasCycle());

        graph.get("Settlement").add("Assessment");

        System.out.println("Loop detected: " + hasCycle());

        graph.get("Settlement").add("Assessment");

        System.out.println("After duplicate edge: " + hasCycle());

        graph.clear();

        System.out.println("Empty graph loop: " + hasCycle());

        bfs("Registration", "Settlement");
    }
}
```

### Output

```text
Shortest Path: [Registration, Assessment, Settlement]
Loop detected: false
Loop detected: true
After duplicate edge: true
Empty graph loop: false
Invalid approval stage
```

### Explanation

I represented the approval stages using a directed graph.
BFS uses a queue to find the path with the fewest transitions.
DFS detects a loop when a stage is revisited within the
current recursion path.

### Test Cases

| Test Case | Result |
|---|---|
| Normal approval flow | No loop |
| Settlement to Assessment | Loop detected |
| Duplicate edge | Existing loop still detected |
| Empty graph | No loop |
| Missing approval stage | Invalid stage |

### Complexity

| Algorithm | Time | Auxiliary Space |
|---|---|---|
| BFS | O(V + E) | O(V) |
| DFS | O(V + E) | O(V) |

V = Number of stages
E = Number of edges
