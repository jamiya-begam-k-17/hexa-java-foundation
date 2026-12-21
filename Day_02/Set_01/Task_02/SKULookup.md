# Day 02 - Set 01 - Task 02

## SKU Lookup using Hash Table and HashMap

### Program

```java
package com.hexaware;

import java.util.HashMap;

class SKUNode {

    int sku;
    String product;
    SKUNode next;

    SKUNode(int sku, String product) {
        this.sku = sku;
        this.product = product;
        this.next = null;
    }
}

class SKUHashTable {

    SKUNode[] table;

    SKUHashTable(int size) {
        table = new SKUNode[size];
    }

    public int hash(int sku) {
        return sku % table.length;
    }

    public void insert(int sku, String product) {

        int index = hash(sku);

        SKUNode current = table[index];

        while (current != null) {

            if (current.sku == sku) {
                current.product = product;
                return;
            }

            current = current.next;
        }

        SKUNode newNode = new SKUNode(sku, product);

        newNode.next = table[index];
        table[index] = newNode;
    }

    public String search(int sku) {

        int index = hash(sku);

        SKUNode current = table[index];

        while (current != null) {

            if (current.sku == sku) {
                return current.product;
            }

            current = current.next;
        }

        return null;
    }
}

public class SKULookup {

    public static void main(String[] args) {

        SKUHashTable smallTable = new SKUHashTable(10);

        smallTable.insert(101, "Laptop");
        smallTable.insert(111, "Mobile");

        System.out.println("Collision Demonstration:");

        System.out.println("Index of 101: " + smallTable.hash(101));
        System.out.println("Index of 111: " + smallTable.hash(111));

        System.out.println("SKU 101: " + smallTable.search(101));
        System.out.println("SKU 111: " + smallTable.search(111));

        int n = 100000;

        SKUHashTable customTable = new SKUHashTable(10000);

        HashMap<Integer, String> map = new HashMap<>();

        for (int i = 1; i <= n; i++) {

            String product = "Product" + i;

            customTable.insert(i, product);
            map.put(i, product);
        }

        int customFound = 0;
        int mapFound = 0;

        long start = System.nanoTime();

        for (int i = 1; i <= n; i++) {

            if (customTable.search(i) != null) {
                customFound++;
            }
        }

        long customTime = System.nanoTime() - start;

        start = System.nanoTime();

        for (int i = 1; i <= n; i++) {

            if (map.get(i) != null) {
                mapFound++;
            }
        }

        long mapTime = System.nanoTime() - start;

        System.out.println("\nPerformance Comparison:");

        System.out.println("Custom Hash Table:");

        System.out.println("SKUs found: " + customFound);
        System.out.println("Time: " + customTime + " ns");

        System.out.println("\nBuilt-in HashMap:");

        System.out.println("SKUs found: " + mapFound);
        System.out.println("Time: " + mapTime + " ns");
    }
}
```

### Expected Output

```text
Collision Demonstration:
Index of 101: 1
Index of 111: 1
SKU 101: Laptop
SKU 111: Mobile

Performance Comparison:
Custom Hash Table:
SKUs found: 100000
Time: 9209581 ns

Built-in HashMap:
SKUs found: 100000
Time: 8255318 ns
```

### Collision Demonstration

Hash function: SKU % table size

101 % 10 = 1
111 % 10 = 1

Index 1 -> 111 (Mobile) -> 101 (Laptop) -> null

Both SKUs are stored in the same bucket using chaining.

### Explanation

I implemented a hash table using an array of linked lists.
Chaining handles collisions by storing multiple products
in the same bucket.

Java HashMap automatically manages capacity, resizing
and collision handling.

Both implementations perform 100,000 SKU lookups.
System.nanoTime() measures the total lookup time.

### Complexity

| Algorithm | Best | Average | Worst | Space |
|---|---|---|---|---|
| Custom Hash Table | O(1) | O(1 + n/m) | O(n) | O(n + m) |
| HashMap | O(1) | O(1) | O(log n)* | O(n) |

n = Number of SKUs
m = Number of buckets

*HashMap can use balanced trees for heavily collided
buckets. O(log n) applies to tree-based lookup with
comparable keys such as Integer.

### Decision Table

| Problem | Data Structure | Reason |
|---|---|---|
| SKU lookup | Hash Table | Fast key-based searching |
| Collision handling | Linked List | Stores multiple entries in a bucket |
| Large-scale SKU lookup | HashMap | Automatic resizing and efficient lookup |
| Performance comparison | System.nanoTime() | Measures lookup duration |
