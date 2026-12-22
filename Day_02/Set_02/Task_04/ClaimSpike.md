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
                System.out.println("Day " + (right + 1) + ": " +
                                   claims[right] +
                                   " claims; run reset");
            }
            else {

                int length = right - left + 1;
                System.out.println("Day " + (right + 1) + ": " +
                                   claims[right] + " claims; run=" +
                                   length);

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
Day 1: 80 claims; run reset
Day 2: 120 claims; run=1
Day 3: 150 claims; run=2
Day 4: 90 claims; run reset
Day 5: 110 claims; run=1
Day 6: 130 claims; run=2
Day 7: 130 claims; run=3
Day 8: 160 claims; run=4
Day 9: 70 claims; run reset
Longest Run: 4 days
Start Day: 5
End Day: 8
Longest Run: 0 days
Day 1: 80 claims; run reset
Day 2: 90 claims; run reset
Day 3: 100 claims; run reset
Longest Run: 0 days
```

### Explanation

The loop examines one day per pass. A value above 100 extends the
current run; 100 or below resets it because the consecutive streak
has ended. The program records the longest run and its first day,
then calculates the final end day from the run length.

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

Each day is examined once, so the run takes O(n) time. This is
optimal because every day's count can change where the longest
run starts or ends. The algorithm stores only a few indices and
counters, so it uses O(1) extra space.
