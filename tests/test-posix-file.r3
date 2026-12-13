^r3/lib/console.r3
^tests/lib.r3

| creat / write / close / open / lseek / read / unlink / access

#fname "/tmp/r3-test-posix-file.txt"
#fd
#buf * 64

: | -- unit -> unit
  'fname libc-unlink drop
  'fname $1a4 libc-creat int32 dup assert-ok 'fd !
  fd "hello world" 11 libc-write 11 assert=
  fd libc-close assert-ok

  'fname 0 libc-access assert-ok

  | O_RDONLY: no mode argument, so no variadic ABI issue on Apple arm64
  'fname 0 0 libc-open int32 dup assert-ok 'fd !
  fd 'buf 64 libc-read 11 assert=
  'buf "hello world" assert-str=

  | SEEK_SET to offset 6, then read the rest over the buffer
  'buf 0 64 cfill
  fd 6 0 libc-lseek 6 assert=
  fd 'buf 64 libc-read 5 assert=
  'buf "world" assert-str=
  | at EOF read returns 0
  fd 'buf 64 libc-read assert-false
  fd libc-close assert-ok

  'fname libc-unlink assert-ok
  'fname 0 libc-access assert-err
  | a second unlink fails
  'fname libc-unlink assert-err
  ;
