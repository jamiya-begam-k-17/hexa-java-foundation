# Day 02 - Set 01 - Task 03

## Microservice Deployment Dependencies

### Program

```java
package com.hexaware;

import java.util.*;

public class MicroserviceDeployment {

    static Map<String, List<String>> graph = new LinkedHashMap<>();

    static Set<String> visited = new HashSet<>();
    static Set<String> visiting = new HashSet<>();

    static List<String> order = new ArrayList<>();

    public static boolean dfs(String service) {

        if (visiting.contains(service)) {
            return false;
        }

        if (visited.contains(service)) {
            return true;
        }

        visiting.add(service);

        for (String dependency : graph.get(service)) {

            if (!dfs(dependency)) {
                return false;
            }
        }

        visiting.remove(service);
        visited.add(service);

        order.add(service);

        return true;
    }

    public static void deploy() {

        visited.clear();
        visiting.clear();
        order.clear();

        for (String service : graph.keySet()) {

            if (!dfs(service)) {

                System.out.println("Circular dependency detected!");
                return;
            }
        }

        System.out.println("Deployment Order: " + order);
    }

    public static void main(String[] args) {

        graph.put("Cart", Arrays.asList("Pricing"));
        graph.put("Pricing", Arrays.asList("Inventory"));
        graph.put("Inventory", new ArrayList<>());
        graph.put("Payment", Arrays.asList("Pricing"));
        graph.put("Order", Arrays.asList("Cart", "Payment"));

        System.out.println("Without Circular Dependency:");
        deploy();

        graph.get("Inventory").add("Cart");

        System.out.println("\nWith Circular Dependency:");
        deploy();
    }
}
```

### Expected Output

```text
Without Circular Dependency:
Deployment Order: [Inventory, Pricing, Cart, Payment, Order]

With Circular Dependency:
Circular dependency detected!
```

### Explanation

DFS visits dependencies before adding a service to the
deployment order.

- visiting: Tracks services in the current recursion path.
- visited: Tracks fully processed services.
- Revisiting a service in visiting indicates a cycle.

A circular dependency prevents a valid deployment order.

### Complexity

| Operation | Best | Average | Worst | Auxiliary Space |
|---|---|---|---|---|
| DFS Topological Sort | O(V+E) | O(V+E) | O(V+E) | O(V) |
| Cycle Detection | O(1) | O(V+E)* | O(V+E) | O(V) |

V = Number of services
E = Number of dependencies

Graph storage: O(V+E)

*Cycle detection may terminate early.


```
