# Day 02 - Set 01 - Task 01

## Product Category BST

### Program

```java
package com.hexaware;

class Node {

    String category;
    Node left;
    Node right;

    Node(String category) {
        this.category = category;
        this.left = null;
        this.right = null;
    }
}

public class CategoryBST {

    public static Node insert(Node root, String category) {

        if (root == null) {
            return new Node(category);
        }

        if (category.compareTo(root.category) < 0) {
            root.left = insert(root.left, category);
        }
        else if (category.compareTo(root.category) > 0) {
            root.right = insert(root.right, category);
        }

        return root;
    }

    public static boolean search(Node root, String category) {

        if (root == null) {
            return false;
        }

        if (root.category.equals(category)) {
            return true;
        }

        if (category.compareTo(root.category) < 0) {
            return search(root.left, category);
        }
        else {
            return search(root.right, category);
        }
    }

    public static void inorder(Node root) {

        if (root != null) {
            inorder(root.left);
            System.out.print(root.category + " ");
            inorder(root.right);
        }
    }

    public static void preorder(Node root) {

        if (root != null) {
            System.out.print(root.category + " ");
            preorder(root.left);
            preorder(root.right);
        }
    }

    public static void postorder(Node root) {

        if (root != null) {
            postorder(root.left);
            postorder(root.right);
            System.out.print(root.category + " ");
        }
    }

    public static void main(String[] args) {

        Node root = null;

        String[] categories = {
            "Home", "Electronics", "Shoes",
            "Books", "Furniture", "Mobiles",
            "Toys", "Beauty", "Clothing",
            "Fitness", "Grocery", "Kitchen",
            "Sports", "Stationery", "Watches"
        };

        for (int i = 0; i < categories.length; i++) {
            root = insert(root, categories[i]);
            System.out.println("Insert pass " + (i + 1) + ": " +
                               categories[i] + " added");
        }

        System.out.println("Inorder Traversal:");
        inorder(root);

        System.out.println("\n\nPreorder Traversal:");
        preorder(root);

        System.out.println("\n\nPostorder Traversal:");
        postorder(root);

        System.out.println("\n\nSearch Results:");

        System.out.println("Mobiles: " + search(root, "Mobiles"));
        System.out.println("Laptops: " + search(root, "Laptops"));
    }
}
```

### Output

```text
Insert pass 1: Home added
Insert pass 2: Electronics added
Insert pass 3: Shoes added
Insert pass 4: Books added
Insert pass 5: Furniture added
Insert pass 6: Mobiles added
Insert pass 7: Toys added
Insert pass 8: Beauty added
Insert pass 9: Clothing added
Insert pass 10: Fitness added
Insert pass 11: Grocery added
Insert pass 12: Kitchen added
Insert pass 13: Sports added
Insert pass 14: Stationery added
Insert pass 15: Watches added
Inorder Traversal:
Beauty Books Clothing Electronics Fitness Furniture Grocery Home Kitchen Mobiles Shoes Sports Stationery Toys Watches

Preorder Traversal:
Home Electronics Books Beauty Clothing Furniture Fitness Grocery Shoes Mobiles Kitchen Toys Sports Stationery Watches

Postorder Traversal:
Beauty Clothing Books Fitness Grocery Furniture Electronics Kitchen Mobiles Stationery Sports Watches Toys Shoes Home

Search Results:
Mobiles: true
Laptops: false
```

### Explanation

Each insert pass places one category in the BST: names that sort
before a node go left, and names that sort after it go right.
The traversal methods visit every node in their specified order.
Inorder visits left, node, right, so it prints the categories
alphabetically. The search example follows the same comparisons.

### Complexity

| Operation | Best | Average | Worst |
|---|---|---|---|
| Insert | O(1) | O(log n) | O(n) |
| Search | O(1) | O(log n) | O(n) |
| Traversal | O(n) | O(n) | O(n) |

Space Complexity: O(n) for storing the tree.

Insertion and search are O(log n) on a reasonably balanced tree,
but this plain BST does not rebalance itself. An unfavorable input
order can make it a chain, taking O(n). Traversals must visit all
n categories, so O(n) is necessary. The recursive calls use O(h)
stack space, where h is the tree height.

### Decision Table

| Problem | Data Structure | Reason |
|---|---|---|
| Category browsing | BST | Alphabetical ordering |
| Category search | BST | Efficient searching |
| Display categories | Tree traversal | Visits all categories |
