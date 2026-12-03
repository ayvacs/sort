# Sorting Algorithms

Common array sorting algorithms implemented in C as a reusable library.

## Compile and test

```bash
make         # Compile the library,
             # generate dist/libsort.a

make clean   # Remove all generated files

make tester  # Generates unit tester executable;
             # run with ./tester
```

## Usage

After compiling:

1. Link the .a file in your compiler:
    ```
    gcc main.c ./lib/libsort.a -I./include -o main
    ```
1. `#include "sort.h"` in your code
1. use any of the library's functions:
    ```c
    void selectionSort(int arr[], int arrLen);
    void bubbleSort(int arr[], int arrLen);
    void insertionSort(int arr[], int arrLen);
    void quickSort(int arr[], int arrLen);
    void mergeSort(int arr[], int arrLen);
    ```