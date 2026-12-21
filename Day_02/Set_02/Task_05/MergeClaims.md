# Day 02 - Set 02 - Task 05

## Merging Regional Claim Lists

### Program

```java
package com.hexaware;

import java.util.Arrays;

public class MergeClaims {

    public static int[] merge(int[] office1, int[] office2) {

        int[] result = new int[office1.length + office2.length];

        int i = 0, j = 0, k = 0;

        while (i < office1.length && j < office2.length) {

            if (office1[i] <= office2[j]) {
                result[k++] = office1[i++];
            }
            else {
                result[k++] = office2[j++];
            }
        }

        while (i < office1.length) {
            result[k++] = office1[i++];
        }

        while (j < office2.length) {
            result[k++] = office2[j++];
        }

        return result;
    }

    public static void main(String[] args) {

        int[] office1 = {101, 103, 105, 107};
        int[] office2 = {102, 103, 106, 108};

        System.out.println("Merged Claims: " +
                Arrays.toString(merge(office1, office2)));

        // Empty input test
        System.out.println("Empty Office: " +
                Arrays.toString(merge(new int[]{}, office2)));

        // Both offices empty
        System.out.println("Both Empty: " +
                Arrays.toString(merge(new int[]{}, new int[]{})));
    }
}
```

### Output

```text
Merged Claims: [101, 102, 103, 103, 105, 106, 107, 108]
Empty Office: [102, 103, 106, 108]
Both Empty: []
```

### Explanation

I used two pointers to compare the claim IDs from both
offices and added the smaller value to the result array.
Once one array was exhausted, I copied the remaining
elements from the other array.

Since both arrays are already sorted, no additional
sorting is required.

### Test Cases

| Test Case | Result |
|---|---|
| Two sorted arrays | Merged in ascending order |
| Duplicate ID 103 | Both retained |
| One empty array | Other array returned as a copy |
| Both arrays empty | Empty array |

### Complexity

| Time | Output Space | Auxiliary Space* |
|---|---|---|
| O(n + m) | O(n + m) | O(1) |

n and m are the lengths of the two arrays.

*Excluding the result array.
