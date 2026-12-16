# Day 01 - Set 03 - Task 01

## Hospital Patient Search

### Program

```java
package com.hexaware;

public class PatientSearch {

    public static int linearSearch(int[] patients, int target) {

        for (int i = 0; i < patients.length; i++) {

            if (patients[i] == target) {
                return i;
            }
        }

        return -1;
    }

    public static int binarySearch(int[] patients, int target) {

        int low = 0;
        int high = patients.length - 1;

        while (low <= high) {

            int mid = (low + high) / 2;

            if (patients[mid] == target) {
                return mid;
            }
            else if (patients[mid] < target) {
                low = mid + 1;
            }
            else {
                high = mid - 1;
            }
        }

        return -1;
    }

    public static void main(String[] args) {

        int[] patients = new int[20000];

        for (int i = 0; i < patients.length; i++) {
            patients[i] = i + 1;
        }

        int[] searchIds = new int[1000];

        for (int i = 0; i < searchIds.length; i++) {
            searchIds[i] = (i + 1) * 20;
        }

        int linearFound = 0;
        int binaryFound = 0;

        long start = System.nanoTime();

        for (int i = 0; i < searchIds.length; i++) {

            if (linearSearch(patients, searchIds[i]) != -1) {
                linearFound++;
            }
        }

        long linearTime = System.nanoTime() - start;

        start = System.nanoTime();

        for (int i = 0; i < searchIds.length; i++) {

            if (binarySearch(patients, searchIds[i]) != -1) {
                binaryFound++;
            }
        }

        long binaryTime = System.nanoTime() - start;

        System.out.println("Total Patients: " + patients.length);
        System.out.println("Total Lookups: " + searchIds.length);

        System.out.println("\nLinear Search:");
        System.out.println("Patients Found: " + linearFound);
        System.out.println("Time: " + linearTime + " ns");

        System.out.println("\nBinary Search:");
        System.out.println("Patients Found: " + binaryFound);
        System.out.println("Time: " + binaryTime + " ns");
    }
}
```

### Test Data

Patient IDs: 1 to 20000

Search IDs: 20, 40, 60, ..., 20000

### Expected Output Format

```text
Total Patients: 20000
Total Lookups: 1000

Linear Search:
Patients Found: 1000
Time: 12893687 ns

Binary Search:
Patients Found: 1000
Time: 555876 ns
```

### Explanation

Linear search checks patients one by one, whereas binary search
reduces the search range by half. Binary search generally takes
less time for large sorted datasets.

### Complexity

| Algorithm | Best | Average | Worst | Space |
|---|---|---|---|---|
| Linear Search | O(1) | O(n) | O(n) | O(1) |
| Binary Search | O(1) | O(log n) | O(log n) | O(1) |
