^r3/lib/console.r3
^tests/lib.r3

| time / localtime / clock_gettime / usleep

#t
#ts1 0 0
#ts2 0 0

:ns | 'ts -- ns
  @+ 1000000000 * swap @ + ;

: | -- unit -> unit
  | after 2023-11-14
  0 libc-time 1700000000 assert>=
  | time(&t) stores the value it returns (allow one tick)
  't libc-time t - 0 1 in? ( 0 nip ) assert-false

  | struct tm: tm_mon at 16, tm_year at 20 (years since 1900)
  't libc-localtime dup assert-true
  dup 20 + d@ 123 assert>=
  16 + d@ 0 11 in? ( 0 nip ) assert-false

  | 4 = CLOCK_MONOTONIC_RAW on both Linux and macOS
  4 'ts1 libc-clock_gettime assert-ok
  20000 libc-usleep assert-ok
  4 'ts2 libc-clock_gettime assert-ok
  'ts2 ns 'ts1 ns - 20000000 assert>=
  ;
