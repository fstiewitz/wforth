#include<sys/stat.h>
#include<stdio.h>
#include<stddef.h>
int main() {
    printf("stat %i\n", sizeof(struct stat));
    printf("st_dev %i %i\n", offsetof(struct stat, st_dev), sizeof(dev_t));
    printf("st_ino %i %i\n", offsetof(struct stat, st_ino), sizeof(ino_t));
    printf("st_mode %i %i\n", offsetof(struct stat, st_mode), sizeof(mode_t));
    printf("st_size %i %i\n", offsetof(struct stat, st_size), sizeof(off_t));
    return 0;
}
