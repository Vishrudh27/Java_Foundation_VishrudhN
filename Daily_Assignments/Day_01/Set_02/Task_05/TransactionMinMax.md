# Day 01 - Set 02 - Task 05

## Highest and Lowest Transaction Amount

### Program

```java
package com.hexaware;

public class TransactionMinMax {

    static int bruteCount = 0;
    static int divideCount = 0;

    public static int[] bruteForce(int[] arr) {

        int min = arr[0];
        int max = arr[0];

        for (int i = 1; i < arr.length; i++) {

            bruteCount++;
            if (arr[i] < min) {
                min = arr[i];
            }

            bruteCount++;
            if (arr[i] > max) {
                max = arr[i];
            }
        }

        return new int[]{min, max};
    }

    public static int[] divideConquer(int[] arr, int low, int high) {

        if (low == high) {
            return new int[]{arr[low], arr[low]};
        }

        if (high == low + 1) {

            divideCount++;

            if (arr[low] < arr[high]) {
                return new int[]{arr[low], arr[high]};
            }
            else {
                return new int[]{arr[high], arr[low]};
            }
        }

        int mid = (low + high) / 2;

        int[] left = divideConquer(arr, low, mid);
        int[] right = divideConquer(arr, mid + 1, high);

        int min = Math.min(left[0], right[0]);
        int max = Math.max(left[1], right[1]);

        divideCount += 2;

        return new int[]{min, max};
    }

    public static void main(String[] args) {

        int[] amounts = {500, 1200, 300, 2500,
                         800, 1500, 200, 900};

        int[] brute = bruteForce(amounts);

        int[] divide = divideConquer(amounts, 0, amounts.length - 1);

        System.out.println("Brute Force:");
        System.out.println("Lowest Amount: " + brute[0]);
        System.out.println("Highest Amount: " + brute[1]);
        System.out.println("Comparisons: " + bruteCount);

        System.out.println("\nDivide and Conquer:");
        System.out.println("Lowest Amount: " + divide[0]);
        System.out.println("Highest Amount: " + divide[1]);
        System.out.println("Comparisons: " + divideCount);
    }
}
```

### Input

```text
500, 1200, 300, 2500, 800, 1500, 200, 900
```

### Expected Output

```text
Brute Force:
Lowest Amount: 200
Highest Amount: 2500
Comparisons: 14

Divide and Conquer:
Lowest Amount: 200
Highest Amount: 2500
Comparisons: 10
```

### Explanation

Brute force checks each amount to find the minimum and maximum.
Divide and conquer splits the array and combines the results.

Both give the same result, but divide and conquer uses fewer
comparisons in this example.

### Complexity

| Algorithm | Best | Average | Worst | Space |
|---|---|---|---|---|
| Brute Force | O(n) | O(n) | O(n) | O(1) |
| Divide and Conquer | O(n) | O(n) | O(n) | O(log n) |
