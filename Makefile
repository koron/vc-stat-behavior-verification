test-wstat64: XlinkOk XlinkBad
	cl /nologo /MD test-wstat64.c /link /OUT:test-wstat64-MD.exe
	cl /nologo /MT test-wstat64.c /link /OUT:test-wstat64-MT.exe
	.\test-wstat64-MD.exe
	.\test-wstat64-MT.exe

XlinkOk: Xfile
	mklink XlinkOk Xfile

XlinkBad:
	IF NOT EXIST XlinkBad mklink XlinkBad DoesNotExist

Xfile:
	COPY NUL Xfile

clean:
	-DEL XlinkBad
	-DEL XlinkOk
	-DEL Xfile
	-DEL /Q *.obj
	-DEL /Q *.exe
