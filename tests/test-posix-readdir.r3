^r3/lib/console.r3
^tests/lib.r3

| opendir / readdir / closedir: find a file we created
| d_name offset in struct dirent is platform specific

#dname "/tmp/r3-test-posix-readdir"
#fname "/tmp/r3-test-posix-readdir/needle.txt"
#dir
#found 0
#count 0

:dname@ | ent -- 'name
|LIN| 19 +
|MAC| 21 +
|HAI| 26 +
  ;

:scan
  ( dir libc-readdir 1?
    1 'count +!
    dname@ "needle.txt" cmpstr 0? ( 1 'found ! ) drop
    ) drop ;

: | -- unit -> unit
  'fname libc-unlink drop
  'dname libc-rmdir drop
  'dname $1ed libc-mkdir assert-ok
  'fname $1a4 libc-creat int32 dup assert-ok libc-close assert-ok

  'dname libc-opendir dup assert-true 'dir !
  scan
  dir libc-closedir assert-ok
  found 1 assert=
  | ".", ".." and needle.txt
  count 3 assert=

  'fname libc-unlink assert-ok
  'dname libc-rmdir assert-ok
  | opening a missing directory returns NULL
  'dname libc-opendir assert-false
  ;
