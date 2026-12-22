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
            System.out.println("Window pass " + (i - window + 2) +
                               "-" + (i + 1) + ": total=" + sum);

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
Window pass 2-5: total=410
Window pass 3-6: total=480
Window pass 4-7: total=490
Window pass 5-8: total=420
Start Hour: 4
End Hour: 7
Total Parcels: 490
Highest Average: 122.5
```

### Explanation

The first pass totals four hours. Each next pass removes the
outgoing hour and adds the new hour, then compares that total
with the best so far. Since every window has four hours, the
largest total also has the largest average. The trace prints
each later window total and the final best window.

### Complexity

| Time | Auxiliary Space |
|---|---|
| O(n) | O(1) |

The algorithm updates one sum per hour, so it takes O(n) time.
This is optimal because each hourly count may affect the answer.
It stores only the current sum and best window, so auxiliary
space is O(1), not counting the input array.

### Conclusion

The sliding window identifies peak parcel traffic,
helping the company plan staffing and parcel handling.
