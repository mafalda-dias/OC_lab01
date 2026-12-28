#include <stdint.h>

uint32_t kernel(const int32_t *q, const int32_t *k, unsigned n)
{
    uint32_t sum = 0;
    for (unsigned i = 0; i < n; ++i)
        sum += (uint32_t)q[i] * (uint32_t)k[i];
    return sum;
}
