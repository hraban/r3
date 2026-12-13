^r3/lib/console.r3
^tests/lib.r3

| ftruncate / fsync / stat (st_size offset is platform specific)

#fname "/tmp/r3-test-posix-stat.bin"
#fd
#st * 256

:stsize | -- size
|LIN| 'st 48 + @
|MAC| 'st 96 + @
|HAI| 'st 32 + @
  ;

: | -- unit -> unit
  'fname $1a4 libc-creat int32 dup assert-ok 'fd !
  fd 12345 libc-ftruncate assert-ok
  fd libc-fsync assert-ok
  fd libc-close assert-ok

  'fname 'st libc-stat assert-ok
  stsize 12345 assert=

  'fname libc-unlink assert-ok
  'fname 'st libc-stat assert-err
  ;
