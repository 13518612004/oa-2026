package com.zhl.oa.controller;

public class BubbleSort {
  public static void sort(int[] arr)  {
    int n = arr.length;
    for (int i = 0; i < n - 1; i++)  {
//      boolean swapped = false;
      for (int j = 0; j < n - i - 1; j++)  {
        if (arr[j] > arr[j + 1])  {
          int temp = arr[j];
          arr[j] = arr[j + 1];
          arr[j + 1] = temp;
//          swapped = true;
        }
      }
//      if (!swapped) break;
    }
  }

  public static void main(String[] args)  {
    int[] arr = {4, 2, 7, 1, 3, 9, 6, 5, 8};
    BubbleSort.sort(arr);
    System.out.println("排序后的数组:");
    for (int i : arr)  {
      System.out.print(i + "  ");
    }
  }
}
