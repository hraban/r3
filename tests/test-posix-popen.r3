^r3/lib/console.r3
^tests/lib.r3

| popen / fgets / pclose, and system's exit status

#fp
#buf * 256

: | -- unit -> unit
  "echo hello; echo world" "r" libc-popen dup assert-true 'fp !
  'buf 256 fp libc-fgets 'buf assert=
  'buf 5 + c@ 10 assert=
  0 'buf 5 + c!
  'buf "hello" assert-str=
  'buf 256 fp libc-fgets 'buf assert=
  0 'buf 5 + c!
  'buf "world" assert-str=
  | EOF
  'buf 256 fp libc-fgets assert-false
  fp libc-pclose

  "true" libc-system int32 0 assert=
  | wait status: exit code in bits 8..15
  "exit 3" libc-system int32 8 >> 3 assert=
  ;
