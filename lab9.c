#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define MAX_FRAGMENTS   32
#define CACHE_SIZE      (16 * 1024 * 1024)
#define OFFSET          (16 * 1024 * 1024) 
#define ELEM_SIZE       sizeof(int)

static void build_list(int *arr, int num_frag, int frag_size, size_t frag_stride_elems) {
    int total = num_frag * frag_size;

    for (int k = 0; k < total; k++) {

        int frag = k % num_frag;
        int pos  = k / num_frag;
        size_t phys = (size_t)frag * frag_stride_elems + pos;

        int next_k = (k + 1) % total;
        int nfrag = next_k % num_frag;
        int npos  = next_k / num_frag;
        size_t nphys = (size_t)nfrag * frag_stride_elems + npos;

        arr[phys] = (int)nphys;
    }
}

static inline unsigned long long rdtsc(void) {
    unsigned int lo, hi;
    __asm__ __volatile__ ("rdtsc" : "=a" (lo), "=d" (hi));
    return ((unsigned long long)hi << 32) | lo;
}

double measure_time(int *arr, int n, int k) {
    int current = 0;
    for (int i = 0; i < n; i++) 
        current = arr[current];

    unsigned long long min_ticks = (unsigned long long)-1;
    int num_tests = 5;

    for (int test = 0; test < num_tests; test++) {
        unsigned long long start = rdtsc();
        current = 0;
        long long total_steps = (long long)n * k;

        for (long long i = 0; i < total_steps; i++) {
            current = arr[current];
        }

        unsigned long long end = rdtsc();
        unsigned long long diff = end - start;

        if (diff < min_ticks) 
            min_ticks = diff;
    }

    return (double)min_ticks / ((long long)n * k);
}

int main(void) {
    int frag_size = CACHE_SIZE / (MAX_FRAGMENTS * (int)ELEM_SIZE);
    size_t frag_stride_elems = OFFSET / ELEM_SIZE;
    size_t total_elems = (size_t)(MAX_FRAGMENTS - 1) * frag_stride_elems + frag_size;

    int *arr = (int *)malloc(total_elems * ELEM_SIZE);

    if (!arr) { 
        printf("Ошибка выделения памяти\n");
        return 1; 
    }

    memset(arr, 0, total_elems * ELEM_SIZE);

    printf("N;такты\n");

    for (int num_frag = 1; num_frag <= MAX_FRAGMENTS; num_frag++) {
        build_list(arr, num_frag, frag_size, frag_stride_elems);

        int total_nodes = num_frag * frag_size;
        long long target_steps = 20LL * 1000 * 1000;
        int k = (int)(target_steps / total_nodes);
        if (k < 4) 
            k = 4;

        double t = measure_time(arr, total_nodes, k);

        printf("%d;%.2f\n", num_frag, t);
    }

    free(arr);
    return 0;
}

