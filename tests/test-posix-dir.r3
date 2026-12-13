^r3/lib/console.r3
^tests/lib.r3

| mkdir / rename / rmdir / access

#d1 "/tmp/r3-test-posix-dir-a"
#d2 "/tmp/r3-test-posix-dir-b"

: | -- unit -> unit
  'd1 libc-rmdir drop
  'd2 libc-rmdir drop

  'd1 $1ed libc-mkdir assert-ok
  'd1 0 libc-access assert-ok
  | already exists
  'd1 $1ed libc-mkdir assert-err

  'd1 'd2 libc-rename assert-ok
  'd1 0 libc-access assert-err
  'd2 0 libc-access assert-ok

  'd2 libc-rmdir assert-ok
  'd2 0 libc-access assert-err
  'd2 libc-rmdir assert-err
  ;
