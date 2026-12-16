# Day 01 - Set 02 - Task 01

## Bank Transaction Search

### Code

```java
package com.hexaware;

public class BankSearch {

    public static int linear(int[] ids, int key) {

        int count = 0;

        for (int i = 0; i < ids.length; i++) {
            count++;

            if (ids[i] == key) {
                return count;
            }
        }

        return count;
    }

    public static int binary(int[] ids, int key) {

        int left = 0;
        int right = ids.length - 1;
        int count = 0;

        while (left <= right) {

            int mid = (left + right) / 2;
            count++;

            if (ids[mid] == key) {
                return count;
            }
            else if (ids[mid] < key) {
                left = mid + 1;
            }
            else {
                right = mid - 1;
            }
        }

        return count;
    }

    public static void main(String[] args) {

        int[] ids = {101, 102, 103, 104, 105,
                     106, 107, 108, 109, 110};

        System.out.println("Linear Search");
        System.out.println("Best Case: " + linear(ids, 101));
        System.out.println("Middle Case: " + linear(ids, 105));
        System.out.println("Worst Case: " + linear(ids, 110));

        System.out.println("\nBinary Search");
        System.out.println("Best Case: " + binary(ids, 105));
        System.out.println("Sample Case: " + binary(ids, 108));
        System.out.println("Worst Case: " + binary(ids, 110));
    }
}
```

### Expected Output

```text
Linear Search
Best Case: 1
Middle Case: 5
Worst Case: 10

Binary Search
Best Case: 1
Sample Case: 2
Worst Case: 4
```

### Explanation

Linear search checks each transaction one by one.
Binary search reduces the search range by half.
Binary search requires fewer comparisons in large sorted arrays.

### Complexity

| Search | Best | Average | Worst | Space |
|---|---|---|---|---|
| Linear | O(1) | O(n) | O(n) | O(1) |
| Binary | O(1) | O(log n) | O(log n) | O(1) |

Average comparisons for 10 successful searches:
- Linear Search: 5.5
- Binary Search: 2.9
