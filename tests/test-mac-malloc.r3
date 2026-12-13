^r3/lib/console.r3

: | -- unit -> unit
  1000 libc-malloc
  dup "0x%h" .println
  libc-free
  ;
