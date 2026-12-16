# Day 01 - Set 03 - Task 03

## Double Booking Detection

### Program

```java
package com.hexaware;

import java.util.HashSet;

public class DuplicateBooking {

    public static void main(String[] args) {

        int[] patients = {101, 102, 103, 101, 102, 101};

        String[] slots = {
            "09:00", "10:00", "09:30",
            "09:00", "10:00", "11:00"
        };

        HashSet<String> bookings = new HashSet<>();

        for (int i = 0; i < patients.length; i++) {

            String key = patients[i] + "|" + slots[i];

            if (bookings.contains(key)) {

                System.out.println("Double Booking: " +
                                   patients[i] + " at " + slots[i]);
            }
            else {
                bookings.add(key);
            }
        }
    }
}
```

### Expected Output

```text
Double Booking: 101 at 09:00
Double Booking: 102 at 10:00
```

### Explanation

I used HashSet to store the patient ID and slot as a combined
key. If the key already exists, it is a double booking.

HashSet provides O(1) average lookup, whereas a list requires
O(n) lookup. Repeated list scans are inefficient for large
appointment records.

### Complexity

| Method | Average Lookup | Average Total Time | Space |
|---|---|---|---|
| List Scan | O(n) | O(n²) | O(n) |
| HashSet | O(1) | O(n) | O(n) |
