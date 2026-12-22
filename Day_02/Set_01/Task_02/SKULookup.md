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
            if (i % 25000 == 0) {
                System.out.println("Insert progress: " + i + "/" + n);
            }
        }

        int customFound = 0;
        int mapFound = 0;

        long start = System.nanoTime();

        for (int i = 1; i <= n; i++) {

            if (customTable.search(i) != null) {
                customFound++;
            }
            if (i % 25000 == 0) {
                System.out.println("Custom lookup pass: " + i +
                                   "/" + n + ", found=" + customFound);
            }
        }

        long customTime = System.nanoTime() - start;

        start = System.nanoTime();

        for (int i = 1; i <= n; i++) {

            if (map.get(i) != null) {
                mapFound++;
            }
            if (i % 25000 == 0) {
                System.out.println("HashMap lookup pass: " + i +
                                   "/" + n + ", found=" + mapFound);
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

### Output

```text
Collision Demonstration:
Index of 101: 1
Index of 111: 1
SKU 101: Laptop
SKU 111: Mobile
Insert progress: 25000/100000
Insert progress: 50000/100000
Insert progress: 75000/100000
Insert progress: 100000/100000
Custom lookup pass: 25000/100000, found=25000
Custom lookup pass: 50000/100000, found=50000
Custom lookup pass: 75000/100000, found=75000
Custom lookup pass: 100000/100000, found=100000
HashMap lookup pass: 25000/100000, found=25000
HashMap lookup pass: 50000/100000, found=50000
HashMap lookup pass: 75000/100000, found=75000
HashMap lookup pass: 100000/100000, found=100000

Performance Comparison:
Custom Hash Table:
SKUs found: 100000
Time: <varies by run> ns

Built-in HashMap:
SKUs found: 100000
Time: <varies by run> ns
```

### Collision Demonstration

Hash function: SKU % table size

101 % 10 = 1
111 % 10 = 1

Index 1 -> 111 (Mobile) -> 101 (Laptop) -> null

Both SKUs are stored in the same bucket using chaining.

### Explanation

The custom table converts each SKU to a bucket number. If two
SKUs have the same bucket, a linked list (chaining) keeps both.
The sample deliberately uses 101 and 111, which both map to
bucket 1. The program inserts 100,000 SKUs and reports lookup progress
every 25,000 checks for both implementations.
`System.nanoTime()` measures each complete lookup run; timings
vary between runs and depend on the computer.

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

The custom table is not guaranteed to remain optimal: too few
buckets create long chains and can make lookup O(n). HashMap
handles resizing and collisions automatically.

### Decision Table

| Problem | Data Structure | Reason |
|---|---|---|
| SKU lookup | Hash Table | Fast key-based searching |
| Collision handling | Linked List | Stores multiple entries in a bucket |
| Large-scale SKU lookup | HashMap | Automatic resizing and efficient lookup |
| Performance comparison | System.nanoTime() | Measures lookup duration |
