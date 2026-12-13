^r3/lib/console.r3
^tests/lib.r3

| anonymous mmap / mprotect / munmap

#p

:MAP_PRIVATE|ANON
|LIN| $22
|MAC| $1002
|HAI| $2002
  ;

: | -- unit -> unit
  | PROT_READ|PROT_WRITE
  0 8192 3 MAP_PRIVATE|ANON -1 0 libc-mmap
  dup -1 =? ( "mmap failed" fail ; ) drop
  dup assert-true 'p !
  | anonymous memory is zeroed
  p @ assert-false
  p 8184 + @ assert-false
  p $1122334455667788 swap !
  p @ $1122334455667788 assert=
  | PROT_READ only: still readable
  p 8192 1 libc-mprotect assert-ok
  p @ $1122334455667788 assert=
  p 8192 libc-munmap assert-ok
  ;
