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

### Expected Output

```text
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

I used a BST to store categories alphabetically.
Smaller values are inserted on the left and larger values
on the right. Inorder traversal displays categories in sorted order.

### Complexity

| Operation | Best | Average | Worst |
|---|---|---|---|
| Insert | O(1) | O(log n) | O(n) |
| Search | O(1) | O(log n) | O(n) |
| Traversal | O(n) | O(n) | O(n) |

Space Complexity: O(n) for storing the tree.

### Decision Table

| Problem | Data Structure | Reason |
|---|---|---|
| Category browsing | BST | Alphabetical ordering |
| Category search | BST | Efficient searching |
| Display categories | Tree traversal | Visits all categories |
