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

            System.out.println("Merge pass: compare " + office1[i] +
                               " and " + office2[j]);
            if (office1[i] <= office2[j]) {
                result[k++] = office1[i++];
            }
            else {
                result[k++] = office2[j++];
            }
            System.out.println("  Merged so far: " +
                    Arrays.toString(Arrays.copyOf(result, k)));
        }

        while (i < office1.length) {
            result[k++] = office1[i++];
            System.out.println("  Copy remaining office 1 claim: " +
                               result[k - 1]);
        }

        while (j < office2.length) {
            result[k++] = office2[j++];
            System.out.println("  Copy remaining office 2 claim: " +
                               result[k - 1]);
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
Merge pass: compare 101 and 102
  Merged so far: [101]
Merge pass: compare 103 and 102
  Merged so far: [101, 102]
Merge pass: compare 103 and 103
  Merged so far: [101, 102, 103]
Merge pass: compare 105 and 103
  Merged so far: [101, 102, 103, 103]
Merge pass: compare 105 and 106
  Merged so far: [101, 102, 103, 103, 105]
Merge pass: compare 107 and 106
  Merged so far: [101, 102, 103, 103, 105, 106]
Merge pass: compare 107 and 108
  Merged so far: [101, 102, 103, 103, 105, 106, 107]
  Copy remaining office 2 claim: 108
Merged Claims: [101, 102, 103, 103, 105, 106, 107, 108]
  Copy remaining office 2 claim: 102
  Copy remaining office 2 claim: 103
  Copy remaining office 2 claim: 106
  Copy remaining office 2 claim: 108
Empty Office: [102, 103, 106, 108]
Both Empty: []
```

### Explanation

The two pointers start at the beginning of the sorted office lists.
Each pass copies the smaller current claim into the result and
advances that pointer. When one list ends, the remaining items in
the other are copied in order. The trace prints each comparison
and the partial merge, showing how the final list is built.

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

Every claim is compared or copied once, so time is O(n+m), which
is optimal because all values must appear in the merged result.
The required output array uses O(n+m) space; aside from it, only
three indices are needed (O(1)). This avoids the extra work of
sorting the combined list again.
