# Day 01 - Set 03 - Task 05

## Doctor Appointment Scheduling

### Program

```java
package com.hexaware;

public class AppointmentSchedule {

    public static int dynamicProgramming(int[] start, int[] end) {

        int n = start.length;
        int[] dp = new int[n];
        int max = 0;

        for (int i = 0; i < n; i++) {

            dp[i] = 1;

            for (int j = 0; j < i; j++) {

                if (end[j] <= start[i]) {

                    if (dp[j] + 1 > dp[i]) {
                        dp[i] = dp[j] + 1;
                    }
                }
            }

            if (dp[i] > max) {
                max = dp[i];
            }
        }

        return max;
    }

    public static int greedy(int[] start, int[] end) {

        int count = 0;
        int lastEnd = 0;

        for (int i = 0; i < start.length; i++) {

            if (start[i] >= lastEnd) {

                count++;
                lastEnd = end[i];

                System.out.println(start[i] + ":00 - " +
                                   end[i] + ":00");
            }
        }

        return count;
    }

    public static void main(String[] args) {

        // Appointments sorted by ending time
        int[] start = {9, 9, 10, 11, 12, 13};
        int[] end = {10, 11, 12, 13, 13, 15};

        System.out.println("Dynamic Programming:");
        System.out.println("Maximum Appointments: " +
                           dynamicProgramming(start, end));

        System.out.println("\nGreedy Approach:");
        System.out.println("Selected Appointments:");

        int result = greedy(start, end);

        System.out.println("Maximum Appointments: " + result);
    }
}
```

### Input

| Appointment | Start | End |
|---|---|---|
| A1 | 09:00 | 10:00 |
| A2 | 09:00 | 11:00 |
| A3 | 10:00 | 12:00 |
| A4 | 11:00 | 13:00 |
| A5 | 12:00 | 13:00 |
| A6 | 13:00 | 15:00 |

### Expected Output

```text
Dynamic Programming:
Maximum Appointments: 4

Greedy Approach:
Selected Appointments:
9:00 - 10:00
10:00 - 12:00
12:00 - 13:00
13:00 - 15:00
Maximum Appointments: 4
```

### Explanation

DP stores the maximum number of compatible appointments ending
at each appointment. Greedy selects the earliest finishing
appointment without overlapping.

Both give the optimal result, but greedy is more efficient
for maximizing the number of appointments.

### Complexity

| Algorithm | Best | Average | Worst | Space |
|---|---|---|---|---|
| Dynamic Programming | O(n²) | O(n²) | O(n²) | O(n) |
| Greedy | O(n) | O(n) | O(n) | O(1) |

The above complexities assume the appointments are already
sorted by ending time.
