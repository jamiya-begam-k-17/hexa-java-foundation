# Day 02 - Set 03 - Task 01

## Logistics Hub BST

### Program

```java
package com.hexaware;

class HubNode {

    String code;
    HubNode left;
    HubNode right;

    HubNode(String code) {
        this.code = code;
        this.left = null;
        this.right = null;
    }
}

public class HubBST {

    public static HubNode insert(HubNode root, String code) {

        if (root == null) {
            return new HubNode(code);
        }

        if (code.compareTo(root.code) < 0) {
            root.left = insert(root.left, code);
        }
        else if (code.compareTo(root.code) > 0) {
            root.right = insert(root.right, code);
        }

        return root;
    }

    public static boolean search(HubNode root, String code) {

        if (root == null) {
            return false;
        }

        if (root.code.equals(code)) {
            return true;
        }

        if (code.compareTo(root.code) < 0) {
            return search(root.left, code);
        }

        return search(root.right, code);
    }

    public static int height(HubNode root) {

        if (root == null) {
            return -1;
        }

        return 1 + Math.max(height(root.left),
                            height(root.right));
    }

    public static void main(String[] args) {

        HubNode root = null;

        String[] hubs = {
            "DEL", "BLR", "HYD", "AMD",
            "CBE", "GOA", "MUM"
        };

        for (String hub : hubs) {
            root = insert(root, hub);
            System.out.println("Insert pass: hub " + hub + " added");
        }

        System.out.println("Search CBE: " + search(root, "CBE"));
        System.out.println("Search PUN: " + search(root, "PUN"));
        System.out.println("Tree Height: " + height(root));

        HubNode sortedRoot = null;

        String[] sortedHubs = {
            "AMD", "BLR", "CBE", "DEL",
            "GOA", "HYD", "MUM"
        };

        for (String hub : sortedHubs) {
            sortedRoot = insert(sortedRoot, hub);
            System.out.println("Sorted insert pass: hub " + hub +
                               " added");
        }

        System.out.println("Sorted Input Height: " +
                           height(sortedRoot));
    }
}
```

### Output

```text
Insert pass: hub DEL added
Insert pass: hub BLR added
Insert pass: hub HYD added
Insert pass: hub AMD added
Insert pass: hub CBE added
Insert pass: hub GOA added
Insert pass: hub MUM added
Search CBE: true
Search PUN: false
Tree Height: 2
Sorted insert pass: hub AMD added
Sorted insert pass: hub BLR added
Sorted insert pass: hub CBE added
Sorted insert pass: hub DEL added
Sorted insert pass: hub GOA added
Sorted insert pass: hub HYD added
Sorted insert pass: hub MUM added
Sorted Input Height: 6
```

### Tree Structure

```text
          DEL
         /   \
       BLR   HYD
      /  \   /  \
    AMD  CBE GOA MUM
```

### Explanation

Each insertion pass places a hub code left or right according to
alphabetical comparison; search follows those same choices. Height
counts edges on the longest path from the root to a leaf (an empty
tree has height -1). The first insertion order forms a balanced
tree of height 2. Sorted input keeps adding to one side, producing
a chain with height 6.

### Complexity

| Operation | Average | Worst |
|---|---|---|
| Insert | O(log n) | O(n) |
| Search | O(log n) | O(n) |
| Height | O(n) | O(n) |

- Tree Storage: O(n)
- Auxiliary Space: O(h)

Insert and search take O(h): O(log n) when the tree is balanced,
but O(n) for sorted input because the unbalanced BST does not
rebalance. The height calculation visits every node, so it is
O(n), which is necessary to inspect the whole tree. Recursive
operations use O(h) stack space.
```
