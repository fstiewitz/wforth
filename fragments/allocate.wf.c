// native c word allocate_c allocate 1 2
#include<stdlib.h>
#include<errno.h>
extern char* wforth_c_s0;
extern long wforth_c_s1;
void allocate_c(unsigned long l) {
    wforth_c_s0 = malloc(l);
    if(!wforth_c_s0) wforth_c_s1 = -errno;
    else wforth_c_s1 = 0;
}
