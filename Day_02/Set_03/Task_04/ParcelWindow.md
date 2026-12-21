# Day 02 - Set 03 - Task 04

## Highest Average Parcel Count using Sliding Window

### Program

```java
package com.hexaware;

public class ParcelWindow {

    public static void highestAverage(int[] parcels) {

        int window = 4;

        if (parcels.length < window) {
            System.out.println("Insufficient hourly data");
            return;
        }

        int sum = 0;

        for (int i = 0; i < window; i++) {
            sum += parcels[i];
        }

        int maxSum = sum;
        int start = 0;

        for (int i = window; i < parcels.length; i++) {

            sum = sum - parcels[i - window] + parcels[i];

            if (sum > maxSum) {
                maxSum = sum;
                start = i - window + 1;
            }
        }

        double average = (double) maxSum / window;

        System.out.println("Start Hour: " + (start + 1));
        System.out.println("End Hour: " + (start + window));
        System.out.println("Total Parcels: " + maxSum);
        System.out.println("Highest Average: " + average);
    }

    public static void main(String[] args) {

        int[] parcels = {40, 60, 80, 120, 150, 130, 90, 50};

        highestAverage(parcels);
    }
}
```

### Window Calculation

| Hours | Total Parcels | Average |
|---|---:|---:|
| 1 - 4 | 300 | 75.0 |
| 2 - 5 | 410 | 102.5 |
| 3 - 6 | 480 | 120.0 |
| 4 - 7 | 490 | 122.5 |
| 5 - 8 | 420 | 105.0 |

### Output

```text
Start Hour: 4
End Hour: 7
Total Parcels: 490
Highest Average: 122.5
```

### Explanation

I calculated the sum of the first four hours.
For every subsequent window, I removed the outgoing
value and added the incoming value.

Since the window size is constant, the window with
the highest sum also has the highest average.

This avoids recalculating the entire sum for each window.

### Complexity

| Time | Auxiliary Space |
|---|---|
| O(n) | O(1) |

### Conclusion

The sliding window identifies peak parcel traffic,
helping the company plan staffing and parcel handling.
