# Day 02 - Set 02 - Task 04

## Longest Claim Spike using Sliding Window

### Program

```java
package com.hexaware;

public class ClaimSpike {

    public static void longestRun(int[] claims) {

        int left = 0;
        int max = 0;
        int start = 0;

        for (int right = 0; right < claims.length; right++) {

            if (claims[right] <= 100) {
                left = right + 1;
            }
            else {

                int length = right - left + 1;

                if (length > max) {
                    max = length;
                    start = left;
                }
            }
        }

        System.out.println("Longest Run: " + max + " days");

        if (max > 0) {
            System.out.println("Start Day: " + (start + 1));
            System.out.println("End Day: " + (start + max));
        }
    }

    public static void main(String[] args) {

        int[] claims = {80, 120, 150, 90, 110, 130, 130, 160, 70};

        longestRun(claims);

        // Empty input
        longestRun(new int[]{});

        // No claims above 100
        longestRun(new int[]{80, 90, 100});
    }
}
```

### Output

```text
Longest Run: 4 days
Start Day: 5
End Day: 8
Longest Run: 0 days
Longest Run: 0 days
```

### Explanation

I extended the window whenever the claim count exceeded 100.
When the count was 100 or below, I reset the window.
The longest window gives the maximum consecutive claim spike.

### Test Cases

| Input | Result |
|---|---|
| Normal input | 4 days |
| Empty array | 0 days |
| Repeated values (130, 130) | Both counted |
| All values <= 100 | 0 days |

### Complexity

| Time | Auxiliary Space |
|---|---|
| O(n) | O(1) |
