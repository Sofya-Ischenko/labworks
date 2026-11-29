#include <stdio.h>
#include <stdlib.h>
#include <time.h>

void fill_forward(int *arr, int n) {
    for (int i = 0; i < n - 1; i++) {
        arr[i] = i + 1;
    }
    arr[n - 1] = 0;
}

void fill_backward(int *arr, int n) {
    arr[0] = n - 1;
    for (int i = 1; i < n; i++) {
        arr[i] = i - 1;
    }
}

void fill_random(int *arr, int n) {
    for (int i = 0; i < n; i++) {
        arr[i] = i;
    }

    for (int i = 0; i < n * 2; i++) {
        int idx1 = rand() % n;
        int idx2 = rand() % n;
        int temp = arr[idx1];
        arr[idx1] = arr[idx2];
        arr[idx2] = temp;
    }

    int *next = (int*)malloc(n * sizeof(int));
    for (int i = 0; i < n; i++) {
        next[arr[i]] = arr[(i + 1) % n];
    }
    
    for (int i = 0; i < n; i++) {
        arr[i] = next[i];
    }

    free(next);
}

static inline unsigned long long rdtsc() {
    unsigned int lo, hi;
    __asm__ __volatile__ ("rdtsc" : "=a" (lo), "=d" (hi));
    return ((unsigned long long)hi << 32) | lo;
}

double measure_time(int *arr, int n, int k) {
    int current = 0;
    for (int i = 0; i < n; i++) {
        current = arr[current];
    }

    unsigned long long min_ticks = -1; 
    int num_tests = 3;

    for (int test = 0; test < num_tests; test++) {
        unsigned long long start = rdtsc();
        
        current = 0;
        long long total_steps = (long long)n * k;

        for (long long i = 0; i < total_steps; i++) {
            current = arr[current];
        }
        
        unsigned long long end = rdtsc();
        unsigned long long diff = end - start;

        if (diff < min_ticks) {
            min_ticks = diff;
        }
    }

    return (double)min_ticks / ((long long)n * k);
}

int main() {
    srand(time(NULL));

    int sizes[1000];
    int count = 0;
    
    for (int n = 256; n <= 8192; n += 512) sizes[count++] = n;
    for (int n = 8192 + 4096; n <= 131072; n += 4096) sizes[count++] = n;
    for (int n = 131072 + 131072; n <= 4194304; n += 131072) sizes[count++] = n;
    for (int n = 4194304 + 524288; n <= 8388608; n += 524288) sizes[count++] = n;

    int k = 100;

    printf("Размер (КБ);Прямой (такты);Обратный (такты);Случайный (такты)\n");

    for (int idx = 0; idx < count; idx++) {
        int n = sizes[idx];
        size_t sz = (size_t)n * sizeof(int);
        double size_kb = (double)sz / 1024.0;
        
        int *arr = (int*)malloc(sz);
        if (!arr) 
            break;

        double t_forward, t_backward, t_random;

        fill_forward(arr, n);
        t_forward = measure_time(arr, n, k);

        fill_backward(arr, n);
        t_backward = measure_time(arr, n, k);

        fill_random(arr, n);
        t_random = measure_time(arr, n, k);

        printf("%.1f;%.2f;%.2f;%.2f\n", size_kb, t_forward, t_backward, t_random);

        free(arr);
    }

    return 0;
}

