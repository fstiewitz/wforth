// native c word free_c free 1 1
#include<stdlib.h>
#include<errno.h>
long free_c(char* a) {
    free(a);
    return 0;
}
