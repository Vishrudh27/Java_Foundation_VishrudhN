# Day 01 - Set 02 - Task 04

## Manual Review and Adjustment Reversal

### Program

```java
package com.hexaware;

class ReviewQueue {

    int[] queue = new int[10];
    int count = 0;

    public void enqueue(int id) {

        if (count == queue.length) {
            System.out.println("Queue is full");
            return;
        }

        queue[count] = id;
        count++;

        System.out.println("Added for review: " + id);
    }

    public void dequeue() {

        if (count == 0) {
            System.out.println("Queue is empty");
            return;
        }

        System.out.println("Reviewed Transaction: " + queue[0]);

        for (int i = 0; i < count - 1; i++) {
            queue[i] = queue[i + 1];
        }

        count--;
    }
}

class AdjustmentStack {

    int[] stack = new int[10];
    int top = -1;

    public void push(int amount) {

        if (top == stack.length - 1) {
            System.out.println("Stack is full");
            return;
        }

        top++;
        stack[top] = amount;
    }

    public int pop() {

        if (top == -1) {
            return -1;
        }

        int amount = stack[top];
        top--;

        return amount;
    }
}

public class ManualReview {

    public static void main(String[] args) {

        ReviewQueue review = new ReviewQueue();

        System.out.println("Manual Review Queue:");

        review.enqueue(101);
        review.enqueue(102);
        review.enqueue(103);

        review.dequeue();
        review.dequeue();

        System.out.println("\nAdjustment Reversal:");

        AdjustmentStack history = new AdjustmentStack();

        int balance = 5000;

        System.out.println("Initial Balance: " + balance);

        history.push(balance);
        balance = balance + 500;

        System.out.println("After Adjustment 1: " + balance);

        history.push(balance);
        balance = balance - 1000;

        System.out.println("After Adjustment 2: " + balance);

        balance = history.pop();
        System.out.println("After First Reversal: " + balance);

        balance = history.pop();
        System.out.println("After Second Reversal: " + balance);
    }
}
```

### Expected Output

```text
Manual Review Queue:
Added for review: 101
Added for review: 102
Added for review: 103
Reviewed Transaction: 101
Reviewed Transaction: 102

Adjustment Reversal:
Initial Balance: 5000
After Adjustment 1: 5500
After Adjustment 2: 4500
After First Reversal: 5500
After Second Reversal: 5000
```

### Explanation

Queue follows FIFO, so the first transaction added is reviewed first.
Stack follows LIFO, so the latest adjustment is reversed first.
Both are implemented using arrays.

### Complexity

| Operation | Best | Average | Worst |
|---|---|---|---|
| Enqueue | O(1) | O(1) | O(1) |
| Dequeue | O(1) | O(n) | O(n) |
| Push | O(1) | O(1) | O(1) |
| Pop | O(1) | O(1) | O(1) |

Space Complexity: O(n) for both structures, where n is the array capacity.
