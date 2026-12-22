# Day 02 - Set 01 - Task 04

## Traffic Analysis using Sliding Window

### Program

```java
package com.hexaware;

public class TrafficAnalysis {

    public static void main(String[] args) {

        int[] requests = new int[1440];

        // Sample traffic for 24 hours
        for (int i = 0; i < requests.length; i++) {
            requests[i] = 50;
        }

        // Peak traffic from 10 AM to 1 PM
        for (int i = 600; i < 780; i++) {
            requests[i] = 200;
        }

        int window = 180;
        int sum = 0;

        for (int i = 0; i < window; i++) {
            sum += requests[i];
        }

        int max = sum;
        int start = 0;

        for (int i = window; i < requests.length; i++) {

            sum = sum + requests[i] - requests[i - window];

            if (sum > max) {
                max = sum;
                start = i - window + 1;
            }

            if ((i - window + 1) % 180 == 0) {
                System.out.println("Sliding pass through minute " +
                                   (i + 1) + ", current total=" + sum);
            }
        }

        int end = start + window;

        System.out.printf("Start Time: %02d:%02d%n",
                          start / 60, start % 60);

        System.out.printf("End Time: %02d:%02d%n",
                          end / 60, end % 60);

        System.out.println("Total Requests: " + max);
    }
}
```

### Output

```text
Sliding pass through minute 360, current total=9000
Sliding pass through minute 540, current total=9000
Sliding pass through minute 720, current total=27000
Sliding pass through minute 900, current total=18000
Sliding pass through minute 1080, current total=9000
Sliding pass through minute 1260, current total=9000
Sliding pass through minute 1440, current total=9000
Start Time: 10:00
End Time: 13:00
Total Requests: 36000
```

### Explanation

The array holds one request count per minute for 24 hours. The
program first totals the first 180 minutes (three hours). Each
next pass slides the window by one minute: it adds the new minute
and removes the minute that left. It remembers the largest total
and its start time. To keep the trace readable, progress is printed
once for every 180 sliding passes.
```
### Complexity

- Time Complexity: O(n)
- Auxiliary Space Complexity: O(1)

Every minute is added and removed at most once, so checking all
possible windows takes O(n) time. This is optimal for arbitrary
minute-by-minute input because each count may affect the answer.
Only the running sum and best window are stored, so extra space
is O(1); retaining the required 1,440 input values takes O(n).
