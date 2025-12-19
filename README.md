# `_wstat64()` behaves differently depending on the C runtime

This project demonstrates that the MSVC `_wstat64()` function behaves
differently for empty symlinks depending on the runtime library.

## Results and steps to reproduce

The results below show that `_wstat64()` from the statically linked C runtime
(`/MT`) fails (returns `-1`) on empty symlinks, while `_wstat64()` from the
dynamically linked C runtime (`/MD`) succeeds (returns `0`) on empty symlinks.

```
# Enable VS 2022
> "C:\Program Files\Microsoft Visual Studio\2022\Enterprise\VC\Auxiliary\Build\vcvarsall.bat" x64

> nmake -nologo test-wstat64
        IF NOT EXIST XlinkBad mklink XlinkBad DoesNotExist
        cl /nologo /MD test-wstat64.c /link /OUT:test-wstat64-MD.exe
test-wstat64.c
        cl /nologo /MT test-wstat64.c /link /OUT:test-wstat64-MT.exe
test-wstat64.c
        .\test-wstat64-MD.exe
_wstat64(XlinkOk)=0
_wstat64(XlinkBad)=0
        .\test-wstat64-MT.exe
_wstat64(XlinkOk)=0
_wstat64(XlinkBad)=-1
```
