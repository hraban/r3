^r3/lib/console.r3
^tests/lib.r3

| chdir / getwd

#buf * 1024

: | -- unit -> unit
  "/" libc-chdir assert-ok
  'buf libc-getwd 'buf assert=
  'buf "/" assert-str=
  "/nonexistent-r3-test-dir" libc-chdir assert-err
  ;
