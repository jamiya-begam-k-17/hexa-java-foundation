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
            System.out.println("Pass: left=" + orders[left] +
                               ", right=" + orders[right] +
                               ", sum=" + sum);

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
Pass: left=100, right=700, sum=800
100 + 700 = 800
Pass: left=200, right=600, sum=800
200 + 600 = 800
Pass: left=300, right=500, sum=800
300 + 500 = 800
```

### Explanation

The values are already sorted, so one pointer starts at each end.
Each pass compares their sum with the gift-card target. If the sum
is too small, move the left pointer to a larger value; if it is
too large, move the right pointer to a smaller value. When a pair
matches, print it and move both pointers to continue searching.

### Complexity

- Time Complexity: O(n)
- Auxiliary Space Complexity: O(1)

The pointers move inward and never move back, so there are at most
n passes: O(n) time. This is optimal for reporting all matching
pairs because many values may need to be checked. Only two indices
and a few variables are needed, giving O(1) extra space. Sorting
would add O(n log n), so this method relies on the assignment's
sorted-input condition.
