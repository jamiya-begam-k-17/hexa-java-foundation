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
            System.out.println("Claim pass " + (i + 1) +
                               ": normalized key=" + key);

            if (claims.contains(key)) {
                System.out.println("Duplicate Claim: " +
                                   policies[i] + " | " + dates[i]);
            }
            else {
                claims.add(key);
                System.out.println("  First submission stored");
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
Claim pass 1: normalized key=pol101|2026-12-01
  First submission stored
Claim pass 2: normalized key=pol102|2026-12-02
  First submission stored
Claim pass 3: normalized key=pol101|2026-12-01
Duplicate Claim: pol101 | 2026-12-01
Claim pass 4: normalized key=pol102|2026-12-02
Duplicate Claim: POL 102 | 2026-12-02
Claim pass 5: normalized key=pol103|2026-12-03
  First submission stored
No claims available
```

### Explanation

The loop handles one claim per pass. It removes spaces and converts
the policy number to lowercase, then joins it with the incident
date to make a consistent key. If the key is already in the set,
the claim is a duplicate; otherwise, the set remembers it.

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

Each claim is normalized and checked once, so average time is
O(n). Hash collisions may require extra comparisons, making the
worst case O(n^2) for a poor hash distribution; this is why
hash-based lookup is fast on average, not guaranteed optimal for
every input. The set stores up to n keys, so space is O(n).
