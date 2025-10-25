#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <stdbool.h>
#include <fcntl.h>
#include <unistd.h>
#include <sys/ioctl.h>

#define CHRDEV_WRITE_VALUE _IOW('C', 0x1, uint32_t*)
#define CHRDEV_READ_VALUE _IOR('C', 0x2, uint32_t*)

int main(int argc, char *argv[]) {
    int fd;
    char option;
    char write_buffer[1024], read_buffer[1024];

    fd = open("/dev/chardev", O_RDWR);
    if (fd < 0){
        printf("Can't open /dev/chardev\n");
        return 1;
    }

    while(true){
        printf("Please enter the option\n");
        printf("\t 1. Write\n");
        printf("\t 2. Read\n");
        printf("\t 3. Write_Value(IOCTL)\n");
        printf("\t 4. Read_Value(IOCTL)\n");
        printf("\t 5. Exit\n");
        scanf(" %c", &option);
        printf("Your option is: %c\n", option);

        switch(option){
            case '1':{
                printf("Enter the string you want to write into the driver: \n");
                scanf(" %[^\t\n]s", write_buffer);
                printf("Data is writing...\n");
                pwrite(fd, write_buffer, strlen(write_buffer), 0);
                printf("Done!\n");
                break;
            }
            case '2':{
                printf("Data Reading...\n");
                pread(fd, read_buffer, 1024, 0);
                printf("Done!\n");
                printf("Data = %s\n\n", read_buffer);
                break;
            }
            case '3':{
                printf("Enter the value you want to write into the ioct value: \n");
                uint32_t value;
                scanf(" %d", &value);
                ioctl(fd, CHRDEV_WRITE_VALUE, &value);
                break;
            }
            case '4':{
                uint32_t value;
                ioctl(fd, CHRDEV_READ_VALUE, &value);
                printf("Read Value = %d\n\n", value);
                break;
            }
            case '5':{
                close(fd);
                exit(1);
                break;
            }
            default:{
                printf("Enter a valid option\n");
                break;
            }
        }
    }

    close(fd);
    return 0;
}