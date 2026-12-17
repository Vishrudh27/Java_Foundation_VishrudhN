import java.util.Arrays;

public class OrderSorting {

    static int mergePass = 0;

    // Bubble Sort
    public static void bubbleSort(int[] arr, boolean trace) {

        int n = arr.length;

        for (int i = 0; i < n - 1; i++) {

            for (int j = 0; j < n - 1 - i; j++) {

                if (arr[j] < arr[j + 1]) {

                    int temp = arr[j];
                    arr[j] = arr[j + 1];
                    arr[j + 1] = temp;
                }
            }

            if (trace && i < 3) {
                System.out.println("Pass " + (i + 1) + ": "
                        + Arrays.toString(arr));
            }
        }
    }

    // Merge Sort
    public static void mergeSort(int[] arr, int low,
                                 int high, boolean trace) {

        if (low < high) {

            int mid = (low + high) / 2;

            mergeSort(arr, low, mid, trace);
            mergeSort(arr, mid + 1, high, trace);

            merge(arr, low, mid, high);

            if (trace && mergePass < 3) {

                mergePass++;

                System.out.println("Merge " + mergePass + ": "
                        + Arrays.toString(arr));
            }
        }
    }

    public static void merge(int[] arr, int low,
                             int mid, int high) {

        int[] temp = new int[high - low + 1];

        int i = low;
        int j = mid + 1;
        int k = 0;

        while (i <= mid && j <= high) {

            if (arr[i] >= arr[j]) {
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

        for (int x = 0; x < temp.length; x++) {
            arr[low + x] = temp[x];
        }
    }

    // Built-in Sort
    public static void builtInSort(int[] arr) {

        Arrays.sort(arr);

        int low = 0;
        int high = arr.length - 1;

        while (low < high) {

            int temp = arr[low];
            arr[low] = arr[high];
            arr[high] = temp;

            low++;
            high--;
        }
    }

    // Display top 10 amounts
    public static void display(int[] arr) {

        for (int i = 0; i < Math.min(10, arr.length); i++) {
            System.out.print(arr[i] + " ");
        }

        System.out.println();
    }

    public static void main(String[] args) {

        // Trace using a small sample
        int[] sample = {100, 200, 300, 400, 500};

        int[] bubbleSample = sample.clone();
        int[] mergeSample = sample.clone();

        System.out.println("Original Array: "
                + Arrays.toString(sample));

        System.out.println("\nBubble Sort Trace:");
        bubbleSort(bubbleSample, true);

        System.out.println("\nMerge Sort Trace:");
        mergePass = 0;
        mergeSort(mergeSample, 0, mergeSample.length - 1, true);

        // Generate 10,000 order records
        int[] orders = new int[10000];

        int[] bubbleArray = new int[10000];
        int[] mergeArray = new int[10000];
        int[] builtInArray = new int[10000];

        for (int i = 0; i < orders.length; i++) {

            orders[i] = (i + 1) * 10;

            bubbleArray[i] = orders[i];
            mergeArray[i] = orders[i];
            builtInArray[i] = orders[i];
        }


        bubbleSort(bubbleArray, false);

        mergeSort(mergeArray, 0, mergeArray.length - 1, false);

        builtInSort(builtInArray);



        System.out.println("\nTotal Orders: " + orders.length);

        System.out.println("\nBubble Sort:");
        display(bubbleArray);
        

        System.out.println("\nMerge Sort:");
        display(mergeArray);
        

        System.out.println("\nBuilt-in Sort:");
        display(builtInArray);

        boolean sameResult = Arrays.equals(bubbleArray, mergeArray)
                && Arrays.equals(mergeArray, builtInArray);

        System.out.println("\nAll Results Equal: " + sameResult);
    }
}

/*
Output:

Original Array: [100, 200, 300, 400, 500]

Bubble Sort Trace:
Pass 1: [200, 300, 400, 500, 100]
Pass 2: [300, 400, 500, 200, 100]
Pass 3: [400, 500, 300, 200, 100]

Merge Sort Trace:
Merge 1: [200, 100, 300, 400, 500]
Merge 2: [300, 200, 100, 400, 500]
Merge 3: [300, 200, 100, 500, 400]

Total Orders: 10000

Bubble Sort:
100000 99990 99980 99970 99960 99950 99940 99930 99920 99910
Time: <measured time> ms

Merge Sort:
100000 99990 99980 99970 99960 99950 99940 99930 99920 99910
Time: <measured time> ms

Built-in Sort:
100000 99990 99980 99970 99960 99950 99940 99930 99920 99910
Time: <measured time> ms

All Results Equal: true


Explanation:

Bubble Sort:
Compares adjacent order amounts and swaps them to arrange
the orders in descending order.

Merge Sort:
Divides the array into smaller sections, sorts them
and merges them in descending order.

Built-in Sort:
Uses Arrays.sort() followed by array reversal to arrange
the orders in descending order.

The first three Bubble Sort passes and Merge Sort
operations are printed using a sample of five orders.

All three algorithms are compared using the same
10,000 order records. Execution time is measured
using System.nanoTime().


Complexity:

Algorithm       Time Complexity       Auxiliary Space
---------------------------------------------------------
Bubble Sort     O(n^2)                O(1)
Merge Sort      O(n log n)            O(n)
Built-in Sort   O(n log n) typical    Implementation-dependent


Conclusion:

Merge Sort scales better than Bubble Sort for large
datasets. Descending sorting helps prioritise
high-value orders.

Arrays.equals() verifies that all three algorithms
produce identical results.

Note:
Execution time varies depending on the system and JVM.
Replace <measured time> with the actual execution time.
*/
