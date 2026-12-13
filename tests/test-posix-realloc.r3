^r3/lib/console.r3
^tests/lib.r3

| malloc, fill, realloc to a larger block: the contents must survive the move

#p

: | -- unit -> unit
  16 libc-malloc dup assert-true 'p !
  p $41 16 cfill
  p 1048576 libc-realloc dup assert-true 'p !
  p c@ $41 assert=
  p 15 + c@ $41 assert=
  | the new area is writable up to its end
  p 1048575 + $42 swap c!
  p 1048575 + c@ $42 assert=
  p libc-free drop
  ;
