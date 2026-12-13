^r3/lib/console.r3
^tests/lib.r3

| byte order helpers, address parsing, hostname, socket create / close

#buf * 256
#addr [ 0 ]

: | -- unit -> unit
  1 libc-htons $ffff and $100 assert=
  $1234 libc-htons $ffff and $3412 assert=

  "127.0.0.1" libc-inet_addr $ffffffff and $0100007f assert=
  "10.1.2.3" 'addr libc-inet_aton 1 assert=
  'addr d@ $0302010a assert=
  "not-an-ip" 'addr libc-inet_aton int32 assert-false

  $0100007f libc-inet_ntoa "127.0.0.1" assert-str=

  'buf 256 libc-gethostname assert-ok
  'buf c@ assert-true

  "tcp" libc-getprotobyname assert-true
  "no-such-proto" libc-getprotobyname assert-false

  | AF_INET SOCK_STREAM
  2 1 0 libc-socket int32 dup assert-ok
  libc-close assert-ok
  | AF_INET SOCK_DGRAM
  2 2 0 libc-socket int32 dup assert-ok
  libc-close assert-ok
  ;
