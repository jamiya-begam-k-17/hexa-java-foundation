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
Route 1: true
Route 2: false
Route 3: true
Route 4: true
Route 5: true
```

### Explanation

I split the route into individual hub codes by ignoring
spaces, commas, hyphens and arrow separators.

Two pointers compare the hub codes from opposite ends
using equalsIgnoreCase(). If any pair does not match,
the route is not a palindrome.

This avoids creating a reversed copy of the route.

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
