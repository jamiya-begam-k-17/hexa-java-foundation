# Day 02 - Set 03 - Task 02

## Parcel Tracking and Duplicate Scan Detection

### Program

```java
package com.hexaware;

import java.util.HashMap;
import java.util.HashSet;

public class ParcelTracking {

    static HashMap<String, HashSet<String>> parcels = new HashMap<>();

    public static void scanParcel(String trackingNumber, String hubCode) {

        if (!parcels.containsKey(trackingNumber)) {
            parcels.put(trackingNumber, new HashSet<>());
        }

        HashSet<String> hubs = parcels.get(trackingNumber);

        if (hubs.contains(hubCode)) {
            System.out.println("Duplicate Scan: " +
                    trackingNumber + " at " + hubCode);
        }
        else {
            hubs.add(hubCode);

            System.out.println("Scan Recorded: " +
                    trackingNumber + " at " + hubCode);
        }
    }

    public static void searchParcel(String trackingNumber) {

        if (parcels.containsKey(trackingNumber)) {
            System.out.println(trackingNumber + " visited: " +
                    parcels.get(trackingNumber));
        }
        else {
            System.out.println("Parcel Not Found: " + trackingNumber);
        }
    }

    public static void main(String[] args) {

        scanParcel("TR101", "CBE");
        scanParcel("TR101", "BLR");
        scanParcel("TR102", "CBE");
        scanParcel("TR101", "CBE");
        scanParcel("TR101", "DEL");
        scanParcel("TR102", "CBE");

        searchParcel("TR101");
        searchParcel("TR105");
    }
}
```

### Data Structure Used

```text
HashMap         HashSet

TR101    --->   [CBE, BLR, DEL]
TR102    --->   [CBE]
```

### Output

```text
Scan Recorded: TR101 at CBE
Scan Recorded: TR101 at BLR
Scan Recorded: TR102 at CBE
Duplicate Scan: TR101 at CBE
Scan Recorded: TR101 at DEL
Duplicate Scan: TR102 at CBE
TR101 visited: [CBE, BLR, DEL]
Parcel Not Found: TR105
```

The order of hubs may vary because HashSet is unordered.

### Explanation

I used a HashMap to store tracking numbers and a HashSet
to maintain the hubs visited by each parcel.

When a parcel is scanned, the program checks whether
the hub already exists in its HashSet. If it exists,
the scan is reported as a duplicate.

Hashing avoids repeatedly searching through all the
previous scan records.

### Test Cases

| Test Case | Result |
|---|---|
| New parcel at CBE | Scan recorded |
| Same parcel at BLR | Scan recorded |
| Same parcel again at CBE | Duplicate scan |
| Different parcel at CBE | Scan recorded |
| Search existing parcel | Visited hubs displayed |
| Search unknown parcel | Parcel not found |

### Complexity

| Operation | Average Time |
|---|---|
| Parcel lookup | O(1) |
| Duplicate detection | O(1) |
| Record scan | O(1) |
| Process n scans | O(n) |

- Space Complexity: O(n)
- Displaying k visited hubs: O(k) under normal hash-table sizing.

### Conclusion

HashMap and HashSet provide efficient parcel tracking
and duplicate scan detection without linear searching.
