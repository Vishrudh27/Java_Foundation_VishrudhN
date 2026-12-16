Day 01 - Set 02 - Task 03
Duplicate Bank Postings
Program
package com.hexaware;

import java.util.HashMap;

public class DuplicatePostings {

    public static void main(String[] args) {

        int[] ids = {101, 102, 103, 104, 105};
        int[] accounts = {501, 502, 501, 501, 502};
        int[] amounts = {500, 800, 500, 500, 800};

        String[] merchants = {
            "Amazon", "Flipkart", "Amazon",
            "Amazon", "Flipkart"
        };

        // Posting time in seconds
        int[] times = {36000, 36010, 36040, 36120, 36150};

        HashMap<String, Integer> records = new HashMap<>();

        for (int i = 0; i < ids.length; i++) {

            String key = accounts[i] + "|" +
                         amounts[i] + "|" + merchants[i];

            if (records.containsKey(key)) {

                int previousTime = records.get(key);

                if (times[i] - previousTime <= 60) {
                    System.out.println("Duplicate Transaction: " + ids[i]);
                }
            }

            records.put(key, times[i]);
        }
    }
}
Expected Output
Duplicate Transaction: 103
Explanation
A HashMap stores the account, amount and merchant as a key and the latest posting time as its value. Transaction 103 is a duplicate because the details match and the time difference is 40 seconds. HashMap provides fast lookups.
Complexity
Best	Average	Worst (conservative)	Space
O(n)	O(n)	O(n²)	O(n)
The worst-case bound allows for hash collisions. Records are assumed to be in chronological order, with integer amounts and consistent merchant names.
