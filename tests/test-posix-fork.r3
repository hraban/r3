^r3/lib/console.r3
^tests/lib.r3

| fork / waitpid: the child exits with 7

#pid
#status 0

: | -- unit -> unit
  libc-fork int32 dup assert-ok 'pid !
  pid 0? ( 7 libc-exit ) drop
  pid 'status 0 libc-waitpid int32 pid assert=
  | WIFEXITED: low 7 bits 0, WEXITSTATUS: bits 8..15
  status $7f and 0 assert=
  status 8 >> $ff and 7 assert=
  | no more children
  -1 'status 0 libc-waitpid assert-err
  ;
