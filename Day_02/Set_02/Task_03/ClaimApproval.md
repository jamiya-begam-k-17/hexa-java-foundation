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
            System.out.println("BFS pass: processing " + current);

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

                System.out.println("  Checking transition " +
                                   current + " -> " + next);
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
        System.out.println("DFS pass: checking " + current);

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
BFS pass: processing Registration
  Checking transition Registration -> Assessment
BFS pass: processing Assessment
  Checking transition Assessment -> Surveyor
  Checking transition Assessment -> Settlement
BFS pass: processing Surveyor
  Checking transition Surveyor -> Settlement
BFS pass: processing Settlement
Shortest Path: [Registration, Assessment, Settlement]
DFS pass: checking Registration
DFS pass: checking Assessment
DFS pass: checking Surveyor
DFS pass: checking Settlement
Loop detected: false
DFS pass: checking Registration
DFS pass: checking Assessment
DFS pass: checking Surveyor
DFS pass: checking Settlement
Loop detected: true
DFS pass: checking Registration
DFS pass: checking Assessment
DFS pass: checking Surveyor
DFS pass: checking Settlement
After duplicate edge: true
Empty graph loop: false
Invalid approval stage
```

### Explanation

Each directed edge means one stage can move to another. BFS
processes stages in increasing number of transitions, so the first
time it reaches the destination it has found a shortest path.
DFS tracks the current recursion path; reaching a stage already
on that path means there is a loop. The trace lines show stages
and transitions as the algorithms examine them.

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

BFS and DFS each examine at most every stage and edge, giving
O(V+E) time and O(V) extra space for their queue/sets and path
tracking. This is optimal when the whole graph may need inspection.
The recursive DFS can reach O(V) call-stack depth on a long chain.
