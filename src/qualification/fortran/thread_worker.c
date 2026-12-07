#include <pthread.h>

extern int fortran_worker(int count);

struct work {
    int count;
    int total;
};

static void *sum_on_worker(void *opaque) {
    struct work *job = opaque;
    job->total = fortran_worker(job->count);
    return 0;
}

int run_fortran_worker(int count) {
    struct work job = {count, 0};
    pthread_t worker;
    int status = pthread_create(&worker, 0, sum_on_worker, &job);
    if (status != 0) {
        return -status;
    }
    status = pthread_join(worker, 0);
    return status == 0 ? job.total : -status;
}
