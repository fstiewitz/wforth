#include<sys/stat.h>
#include<stdio.h>
#include<stddef.h>
int main() {
    printf("stat %i\n", sizeof(struct stat));
    printf("st_size %i %i\n", offsetof(struct stat, st_size), sizeof(off_t));
    return 0;
}
