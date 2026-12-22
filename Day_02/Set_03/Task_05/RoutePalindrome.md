# Day 02 - Set 03 - Task 05

## Delivery Route Palindrome using Two Pointers

### Program

```java
package com.hexaware;

public class RoutePalindrome {

    public static boolean isPalindrome(String route) {

        if (route.trim().isEmpty()) {
            return true;
        }

        String[] hubs = route.trim().split("[\\s,>\\-]+");

        int left = 0;
        int right = hubs.length - 1;

        while (left < right) {

            System.out.println("Compare pass: " + hubs[left] +
                               " with " + hubs[right]);
            if (!hubs[left].equalsIgnoreCase(hubs[right])) {
                return false;
            }

            left++;
            right--;
        }

        return true;
    }

    public static void main(String[] args) {

        String route1 = "CBE - BLR - DEL - blr - cbe";
        String route2 = "CBE -> BLR -> MUM";
        String route3 = "DEL, BLR, del";
        String route4 = "CBE - CBE";
        String route5 = "";

        System.out.println("Route 1: " + isPalindrome(route1));
        System.out.println("Route 2: " + isPalindrome(route2));
        System.out.println("Route 3: " + isPalindrome(route3));
        System.out.println("Route 4: " + isPalindrome(route4));
        System.out.println("Route 5: " + isPalindrome(route5));
    }
}
```

### Output

```text
Compare pass: CBE with cbe
Compare pass: BLR with blr
Route 1: true
Compare pass: CBE with MUM
Route 2: false
Compare pass: DEL with del
Route 3: true
Compare pass: CBE with CBE
Route 4: true
Route 5: true
```

### Explanation

The route is split into hub codes, ignoring spaces and separators.
Two pointers compare the first and last codes, then move inward.
If any pair differs (ignoring letter case), the route is not a
palindrome; if all pairs match, it is. Each comparison pass is
printed so the result can be followed.

### Test Cases

| Route | Result |
|---|---|
| CBE - BLR - DEL - blr - cbe | true |
| CBE -> BLR -> MUM | false |
| DEL, BLR, del | true |
| CBE - CBE | true |
| Empty route | true |

### Complexity

| Time | Space |
|---|---|
| O(n) | O(n) |

n is the length of the route description.

The split operation requires O(n) space, while
the two-pointer comparison uses O(1) additional space.

At most half the hub codes are compared, which is O(n) time and
optimal because a mismatch could occur at any position. Splitting
the route uses O(n) space; comparison itself needs only O(1).
The split's space cost means this implementation is not constant
space overall.
