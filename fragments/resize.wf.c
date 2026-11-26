// native c word resize_c resize 2 2
#include<stdlib.h>
#include<errno.h>
extern char* wforth_c_s0;
extern long wforth_c_s1;
void resize_c(void* addr, unsigned long l) {
    wforth_c_s0 = realloc(addr, l);
    if(!wforth_c_s0 && l) wforth_c_s1 = -errno;
    else wforth_c_s1 = 0;
}
