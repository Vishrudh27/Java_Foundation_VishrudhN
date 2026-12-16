# Day 01 - Set 03 - Task 02

## Hospital Appointment Sorting

### Program

```java
package com.hexaware;

class Appointment {

    int id;
    int urgency;
    String arrival;

    Appointment(int id, int urgency, String arrival) {
        this.id = id;
        this.urgency = urgency;
        this.arrival = arrival;
    }
}

public class AppointmentSort {

    static int selectionSwaps = 0;
    static int quickSwaps = 0;

    public static boolean comesFirst(Appointment a, Appointment b) {

        if (a.urgency == b.urgency) {
            return a.arrival.compareTo(b.arrival) < 0;
        }

        return a.urgency < b.urgency;
    }

    public static void selectionSort(Appointment[] arr) {

        for (int i = 0; i < arr.length - 1; i++) {

            int min = i;

            for (int j = i + 1; j < arr.length; j++) {

                if (comesFirst(arr[j], arr[min])) {
                    min = j;
                }
            }

            if (min != i) {
                Appointment temp = arr[i];
                arr[i] = arr[min];
                arr[min] = temp;

                selectionSwaps++;
            }
        }
    }

    public static int partition(Appointment[] arr, int low, int high) {

        Appointment pivot = arr[high];
        int i = low - 1;

        for (int j = low; j < high; j++) {

            if (comesFirst(arr[j], pivot)) {

                i++;

                if (i != j) {
                    Appointment temp = arr[i];
                    arr[i] = arr[j];
                    arr[j] = temp;

                    quickSwaps++;
                }
            }
        }

        if (i + 1 != high) {
            Appointment temp = arr[i + 1];
            arr[i + 1] = arr[high];
            arr[high] = temp;

            quickSwaps++;
        }

        return i + 1;
    }

    public static void quickSort(Appointment[] arr, int low, int high) {

        if (low < high) {

            int pivot = partition(arr, low, high);

            quickSort(arr, low, pivot - 1);
            quickSort(arr, pivot + 1, high);
        }
    }

    public static void display(Appointment[] arr) {

        System.out.println("ID | Urgency | Arrival");

        for (int i = 0; i < arr.length; i++) {
            System.out.println(arr[i].id + " | " +
                               arr[i].urgency + " | " +
                               arr[i].arrival);
        }
    }

    public static void main(String[] args) {

        Appointment[] records = {
            new Appointment(101, 3, "09:00"),
            new Appointment(102, 1, "09:30"),
            new Appointment(103, 2, "09:10"),
            new Appointment(104, 1, "09:15"),
            new Appointment(105, 2, "09:05")
        };

        Appointment[] copy = new Appointment[records.length];

        for (int i = 0; i < records.length; i++) {
            copy[i] = records[i];
        }

        long start = System.nanoTime();

        selectionSort(records);

        long selectionTime = System.nanoTime() - start;

        start = System.nanoTime();

        quickSort(copy, 0, copy.length - 1);

        long quickTime = System.nanoTime() - start;

        System.out.println("Selection Sort:");
        display(records);
        System.out.println("Swaps: " + selectionSwaps);
        System.out.println("Time: " + selectionTime + " ns");

        System.out.println("\nQuick Sort:");
        display(copy);
        System.out.println("Swaps: " + quickSwaps);
        System.out.println("Time: " + quickTime + " ns");
    }
}
```

### Expected Output

```text
Selection Sort:
ID | Urgency | Arrival
104 | 1 | 09:15
102 | 1 | 09:30
105 | 2 | 09:05
103 | 2 | 09:10
101 | 3 | 09:00
Swaps: 3
Time: 21861 ns

Quick Sort:
ID | Urgency | Arrival
104 | 1 | 09:15
102 | 1 | 09:30
105 | 2 | 09:05
103 | 2 | 09:10
101 | 3 | 09:00
Swaps: 5
Time: 7264 ns
```

### Selection Sort Trace

Patient IDs after each pass:

| Pass | Order |
|---|---|
| Initial | 101, 102, 103, 104, 105 |
| Pass 1 | 104, 102, 103, 101, 105 |
| Pass 2 | 104, 102, 103, 101, 105 |
| Pass 3 | 104, 102, 105, 101, 103 |
| Pass 4 | 104, 102, 105, 103, 101 |

### Explanation

Appointments are sorted by urgency first and arrival time next.
Selection sort performs fewer swaps in this example, while
quick sort is generally faster for large datasets.

### Complexity

| Algorithm | Best | Average | Worst | Space |
|---|---|---|---|---|
| Selection Sort | O(n²) | O(n²) | O(n²) | O(1) |
| Quick Sort | O(n log n) | O(n log n) | O(n²) | O(log n) average |

Quick sort requires O(n) stack space in the worst case.
