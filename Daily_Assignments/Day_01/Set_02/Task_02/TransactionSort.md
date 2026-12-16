# Day 01 - Set 02 - Task 02

## Sorting Bank Statements

### Program

```java
package com.hexaware;

class Transaction {

    int id;
    String date;

    Transaction(int id, String date) {
        this.id = id;
        this.date = date;
    }
}

public class TransactionSort {

    public static void insertionSort(Transaction[] arr) {

        for (int i = 1; i < arr.length; i++) {

            Transaction key = arr[i];
            int j = i - 1;

            while (j >= 0 && arr[j].date.compareTo(key.date) > 0) {
                arr[j + 1] = arr[j];
                j--;
            }

            arr[j + 1] = key;
        }
    }

    public static void mergeSort(Transaction[] arr, int low, int high) {

        if (low < high) {

            int mid = (low + high) / 2;

            mergeSort(arr, low, mid);
            mergeSort(arr, mid + 1, high);

            merge(arr, low, mid, high);
        }
    }

    public static void merge(Transaction[] arr, int low, int mid, int high) {

        Transaction[] temp = new Transaction[high - low + 1];

        int i = low;
        int j = mid + 1;
        int k = 0;

        while (i <= mid && j <= high) {

            if (arr[i].date.compareTo(arr[j].date) <= 0) {
                temp[k] = arr[i];
                i++;
            }
            else {
                temp[k] = arr[j];
                j++;
            }

            k++;
        }

        while (i <= mid) {
            temp[k] = arr[i];
            i++;
            k++;
        }

        while (j <= high) {
            temp[k] = arr[j];
            j++;
            k++;
        }

        for (int p = 0; p < temp.length; p++) {
            arr[low + p] = temp[p];
        }
    }

    public static void display(Transaction[] arr) {

        for (int i = 0; i < arr.length; i++) {
            System.out.println(arr[i].id + " | " + arr[i].date);
        }
    }

    public static void main(String[] args) {

        Transaction[] statement = {
            new Transaction(101, "2026-12-05 10:00"),
            new Transaction(102, "2026-12-02 09:00"),
            new Transaction(103, "2026-12-04 11:00"),
            new Transaction(104, "2026-12-02 09:00"),
            new Transaction(105, "2026-12-01 12:00")
        };

        Transaction[] copy = new Transaction[statement.length];

        for (int i = 0; i < statement.length; i++) {
            copy[i] = statement[i];
        }

        System.out.println("Original Statement:");
        display(statement);

        insertionSort(statement);

        System.out.println("\nInsertion Sort:");
        display(statement);

        mergeSort(copy, 0, copy.length - 1);

        System.out.println("\nMerge Sort:");
        display(copy);
    }
}
```

### Expected Output

```text
Original Statement:
101 | 2026-12-05 10:00
102 | 2026-12-02 09:00
103 | 2026-12-04 11:00
104 | 2026-12-02 09:00
105 | 2026-12-01 12:00

Insertion Sort:
105 | 2026-12-01 12:00
102 | 2026-12-02 09:00
104 | 2026-12-02 09:00
103 | 2026-12-04 11:00
101 | 2026-12-05 10:00

Merge Sort:
105 | 2026-12-01 12:00
102 | 2026-12-02 09:00
104 | 2026-12-02 09:00
103 | 2026-12-04 11:00
101 | 2026-12-05 10:00
```

### Explanation

Insertion sort shifts elements to their correct position, while
merge sort divides and merges the elements in sorted order.

Both are stable because transactions 102 and 104 have the same
timestamp and maintain their original order. This helps preserve
the posting sequence.

### Complexity

| Algorithm | Best | Average | Worst | Space |
|---|---|---|---|---|
| Insertion Sort | O(n) | O(n²) | O(n²) | O(1) |
| Merge Sort | O(n log n) | O(n log n) | O(n log n) | O(n) |

Insertion sort is better for small or nearly sorted data,
while merge sort is better for large datasets.
