#include <stdio.h>
#include <sys/stat.h>

void checkStat(const wchar_t* path) {
    struct __stat64 st;
    int r = _wstat64(path, &st);
    printf("_wstat64(%ls)=%d\n", path, r);
}

int main(int argc, char **argv) {
    checkStat(L"XlinkOk");
    checkStat(L"XlinkBad");
    return 0;
}
