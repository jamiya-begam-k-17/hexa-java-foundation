# Day 02 - Set 02 - Task 02

## Duplicate Claim Detection

### Program

```java
package com.hexaware;

import java.util.HashSet;
import java.util.Locale;

public class DuplicateClaims {

    public static void checkClaims(String[] policies, String[] dates) {

        HashSet<String> claims = new HashSet<>();

        if (policies.length == 0) {
            System.out.println("No claims available");
            return;
        }

        for (int i = 0; i < policies.length; i++) {

            String policy = policies[i].replaceAll("\\s+", "")
                                       .toLowerCase(Locale.ROOT);

            String date = dates[i].replaceAll("\\s+", "");

            String key = policy + "|" + date;

            if (claims.contains(key)) {
                System.out.println("Duplicate Claim: " +
                                   policies[i] + " | " + dates[i]);
            }
            else {
                claims.add(key);
            }
        }
    }

    public static void main(String[] args) {

        String[] policies = {
            "POL101", "POL102", "pol101",
            "POL 102", "POL103"
        };

        String[] dates = {
            "2026-12-01", "2026-12-02", "2026-12-01",
            "2026-12-02", "2026-12-03"
        };

        checkClaims(policies, dates);

        // Empty input test
        checkClaims(new String[]{}, new String[]{});
    }
}
```

### Output

```text
Duplicate Claim: pol101 | 2026-12-01
Duplicate Claim: POL 102 | 2026-12-02
No claims available
```

### Explanation

I removed unnecessary spaces and converted policy numbers
to lowercase before combining them with the incident date.
The combined key is stored in a HashSet to identify duplicates.

### Collision Handling

HashSet internally uses HashMap. When two different keys
map to the same bucket, Java handles them using linked lists
or balanced trees. The equals() method distinguishes
different keys from actual duplicates.

### Test Cases

| Input | Result |
|---|---|
| POL101 and pol101, same date | Duplicate |
| POL102 and POL 102, same date | Duplicate |
| POL103, new claim | Accepted |
| Empty input | No claims available |

### Complexity

| Time (Average) | Space |
|---|---|
| O(n) | O(n) |

Assuming fixed-length policy numbers and dates.
