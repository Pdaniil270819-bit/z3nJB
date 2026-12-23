#include "jb_core.h"
#include <unistd.h>
#include <sys/utsname.h>
#include <sys/stat.h>

static struct utsname sys_info;

const char* get_device_arch(void) {
    uname(&sys_info);
    return sys_info.machine;
}

int check_jb_environment(void) {
    struct stat st;
    if (getuid() == 0) {
        return 2; // Получены права root
    }
    if (stat("/var/jb", &st) == 0) {
        return 1; // Директория /var/jb уже существует
    }
    return 0; // Обычная среда без джейлбрейка
}
