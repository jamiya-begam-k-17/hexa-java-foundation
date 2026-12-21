# Day 02 - Set 01 - Task 05

## Gift Card Pair Search using Two Pointers

### Program

```java
package com.hexaware;

public class GiftCardPairs {

    public static void main(String[] args) {

        int[] orders = {100, 200, 300, 400, 500, 600, 700};
        int target = 800;

        int left = 0;
        int right = orders.length - 1;

        boolean found = false;

        while (left < right) {

            int sum = orders[left] + orders[right];

            if (sum == target) {

                System.out.println(orders[left] + " + " +
                                   orders[right] + " = " + target);

                found = true;

                left++;
                right--;
            }
            else if (sum < target) {
                left++;
            }
            else {
                right--;
            }
        }

        if (!found) {
            System.out.println("No pairs found");
        }
    }
}
```

### Output

```text
100 + 700 = 800
200 + 600 = 800
300 + 500 = 800
```

### Explanation

I used two pointers starting from both ends of the sorted
array. If the sum is smaller than the target, the left
pointer moves forward. If it is greater, the right pointer
moves backward. When a pair is found, both pointers move.

### Complexity

- Time Complexity: O(n)
- Auxiliary Space Complexity: O(1)
