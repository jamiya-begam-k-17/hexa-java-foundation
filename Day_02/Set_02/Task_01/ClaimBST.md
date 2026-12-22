# Day 02 - Set 02 - Task 01

## Insurance Claim BST

### Program

```java
package com.hexaware;

class ClaimNode {

    int id;
    ClaimNode left;
    ClaimNode right;

    ClaimNode(int id) {
        this.id = id;
        this.left = null;
        this.right = null;
    }
}

public class ClaimBST {

    public static ClaimNode insert(ClaimNode root, int id) {

        if (root == null) {
            return new ClaimNode(id);
        }

        if (id < root.id) {
            root.left = insert(root.left, id);
        }
        else if (id > root.id) {
            root.right = insert(root.right, id);
        }

        return root;
    }

    public static boolean search(ClaimNode root, int id) {

        if (root == null) {
            return false;
        }

        if (root.id == id) {
            return true;
        }

        if (id < root.id) {
            return search(root.left, id);
        }

        return search(root.right, id);
    }

    public static void inorder(ClaimNode root) {

        if (root != null) {
            inorder(root.left);
            System.out.print(root.id + " ");
            inorder(root.right);
        }
    }

    public static void preorder(ClaimNode root) {

        if (root != null) {
            System.out.print(root.id + " ");
            preorder(root.left);
            preorder(root.right);
        }
    }

    public static void postorder(ClaimNode root) {

        if (root != null) {
            postorder(root.left);
            postorder(root.right);
            System.out.print(root.id + " ");
        }
    }

    public static void main(String[] args) {

        ClaimNode root = null;

        // Empty tree test
        System.out.println("Empty Tree Search: " + search(root, 101));

        int[] claims = {104, 102, 106, 101, 103, 105, 107};

        for (int i = 0; i < claims.length; i++) {
            root = insert(root, claims[i]);
            System.out.println("Insert pass " + (i + 1) + ": claim " +
                               claims[i] + " processed");
        }

        // Duplicate claim ID
        root = insert(root, 102);

        System.out.println("\nInorder:");
        inorder(root);

        System.out.println("\nPreorder:");
        preorder(root);

        System.out.println("\nPostorder:");
        postorder(root);

        System.out.println("\n\nSearch 105: " + search(root, 105));
        System.out.println("Search 110: " + search(root, 110));
    }
}
```

### Output

```text
Empty Tree Search: false
Insert pass 1: claim 104 processed
Insert pass 2: claim 102 processed
Insert pass 3: claim 106 processed
Insert pass 4: claim 101 processed
Insert pass 5: claim 103 processed
Insert pass 6: claim 105 processed
Insert pass 7: claim 107 processed

Inorder:
101 102 103 104 105 106 107
Preorder:
104 102 101 103 106 105 107
Postorder:
101 103 102 105 107 106 104

Search 105: true
Search 110: false
```

### Explanation

Each insert pass compares a claim ID with nodes in the tree and
places it to the left if smaller or right if larger. A duplicate
does not create another node. The traversal methods print nodes in
three different orders; inorder (left, node, right) lists IDs in
ascending order. Search follows the same comparisons.

### Test Cases

| Test Case | Result |
|---|---|
| Empty tree search | false |
| Duplicate ID 102 | Ignored |
| Search 105 | true |
| Search 110 | false |

### Complexity

| Operation | Best | Average | Worst |
|---|---|---|---|
| Insert | O(1) | O(log n) | O(n) |
| Search | O(1) | O(log n) | O(n) |
| Traversal | O(n) | O(n) | O(n) |

- Tree Storage: O(n)
- Auxiliary Space: O(h), where h is the tree height.

Insert and search take O(h), where h is tree height: about O(log n)
when balanced, but O(n) if the tree becomes a chain. The plain BST
does not rebalance, so the worst case is not optimal. Any traversal
visits every node and therefore takes O(n); recursion uses O(h)
stack space.
