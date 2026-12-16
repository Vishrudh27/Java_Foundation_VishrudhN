# Day 01 - Set 03 - Task 04

## Hospital Token Queue and Patient History

### Program

```java
package com.hexaware;

class TokenQueue {

    int[] tokens = new int[10];
    int count = 0;

    public void enqueue(int token) {

        if (count == tokens.length) {
            System.out.println("Queue is full");
            return;
        }

        tokens[count] = token;
        count++;

        System.out.println("Token added: " + token);
    }

    public void dequeue() {

        if (count == 0) {
            System.out.println("Queue is empty");
            return;
        }

        System.out.println("Serving token: " + tokens[0]);

        for (int i = 0; i < count - 1; i++) {
            tokens[i] = tokens[i + 1];
        }

        count--;
    }
}

class PatientHistory {

    int[] patients = new int[10];
    int top = -1;

    public void push(int id) {

        if (top == patients.length - 1) {
            System.out.println("History is full");
            return;
        }

        top++;
        patients[top] = id;

        System.out.println("Patient viewed: " + id);
    }

    public void pop() {

        if (top == -1) {
            System.out.println("History is empty");
            return;
        }

        System.out.println("Removed from history: " + patients[top]);
        top--;
    }

    public void peek() {

        if (top == -1) {
            System.out.println("History is empty");
            return;
        }

        System.out.println("Recently viewed patient: " + patients[top]);
    }
}

public class HospitalDesk {

    public static void main(String[] args) {

        TokenQueue line = new TokenQueue();

        System.out.println("Walk-in Token Queue:");

        line.enqueue(1);
        line.enqueue(2);
        line.enqueue(3);

        line.dequeue();
        line.dequeue();

        System.out.println("\nPatient View History:");

        PatientHistory history = new PatientHistory();

        history.push(101);
        history.push(102);
        history.push(103);

        history.peek();
        history.pop();
        history.peek();
    }
}
```

### Expected Output

```text
Walk-in Token Queue:
Token added: 1
Token added: 2
Token added: 3
Serving token: 1
Serving token: 2

Patient View History:
Patient viewed: 101
Patient viewed: 102
Patient viewed: 103
Recently viewed patient: 103
Removed from history: 103
Recently viewed patient: 102
```

### Explanation

I used a queue to serve patients in FIFO order and a stack
to access recently viewed patients in LIFO order.
Both are implemented using arrays without collections.

### Complexity

| Operation | Best | Average | Worst |
|---|---|---|---|
| Enqueue | O(1) | O(1) | O(1) |
| Dequeue | O(1) | O(n) | O(n) |
| Push | O(1) | O(1) | O(1) |
| Pop | O(1) | O(1) | O(1) |
| Peek | O(1) | O(1) | O(1) |

Space Complexity: O(n) for both structures.
