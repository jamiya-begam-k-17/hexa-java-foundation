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
        System.out.println("DFS pass: checking " + service);

        for (String dependency : graph.get(service)) {

            System.out.println("  " + service + " depends on " + dependency);
            if (!dfs(dependency)) {
                return false;
            }
        }

        visiting.remove(service);
        visited.add(service);

        order.add(service);
        System.out.println("  Added to deployment order: " + service);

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

### Output

```text
Without Circular Dependency:
DFS pass: checking Cart
  Cart depends on Pricing
DFS pass: checking Pricing
  Pricing depends on Inventory
DFS pass: checking Inventory
  Added to deployment order: Inventory
  Added to deployment order: Pricing
  Added to deployment order: Cart
DFS pass: checking Payment
  Payment depends on Pricing
  Added to deployment order: Payment
DFS pass: checking Order
  Order depends on Cart
  Order depends on Payment
  Added to deployment order: Order
Deployment Order: [Inventory, Pricing, Cart, Payment, Order]

With Circular Dependency:
DFS pass: checking Cart
  Cart depends on Pricing
DFS pass: checking Pricing
  Pricing depends on Inventory
DFS pass: checking Inventory
  Inventory depends on Cart
Circular dependency detected!
```

### Explanation

For each service, DFS first checks its dependencies. A service is
added to the order only after all its dependencies are complete,
so dependencies appear first. `visiting` contains the current DFS
path; finding a service there means the path has looped. `visited`
avoids processing a completed service again.

### Complexity

| Operation | Best | Average | Worst | Auxiliary Space |
|---|---|---|---|---|
| DFS Topological Sort | O(V+E) | O(V+E) | O(V+E) | O(V) |
| Cycle Detection | O(1) | O(V+E)* | O(V+E) | O(V) |

V = Number of services
E = Number of dependencies

Graph storage: O(V+E)

*Cycle detection may terminate early.

DFS visits each service and dependency edge at most once, so its
time is O(V+E), with O(V) state and recursion stack. This is
optimal for checking the whole graph because every vertex and edge
may affect whether deployment is possible. A recursive DFS can use
O(V) stack space on a long dependency chain.


```
