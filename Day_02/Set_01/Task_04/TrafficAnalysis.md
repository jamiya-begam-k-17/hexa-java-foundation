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
Start Time: 10:00
End Time: 13:00
Total Requests: 36000
```

### Explanation

First, I calculated the total requests for the first 180
minutes. Then I moved the window one minute at a time by
adding the incoming value and subtracting the outgoing value.

Whenever the sum was greater than the previous maximum,
I updated the maximum and starting time.
```
### Complexity

- Time Complexity: O(n)
- Auxiliary Space Complexity: O(1)

The sliding window processes each element in constant time
without using any additional array.
