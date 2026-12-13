^r3/lib/console.r3

::nbnot
    0? (
        drop
        1
        ;
    )
    drop
    0
    ;

| msg -- ; print msg and exit the test with status 1
::fail
    .println
    1 libc-exit
    ;

| v -- v' ; sign-extend the low 32 bits (C int return values)
::int32
    32 << 32 >>
    ;

| actual fixture
::assert=
    2dup <>? (
        drop
        "Expected %d, got %d" fail
        ;
    )
    3drop
    ;

| v -- ; fail if v is 0 (e.g. a NULL pointer)
::assert-true
    0? (
        "Expected non-zero value" fail
        ;
    )
    drop
    ;

| v -- ; fail if v is not 0
::assert-false
    1? (
        "Expected 0, got %d" fail
        ;
    )
    drop
    ;

| ret -- ; C int return value must be >= 0 (no error)
::assert-ok
    int32 -? (
        "Expected success (>= 0), got %d" fail
        ;
    )
    drop
    ;

| ret -- ; C int return value must be -1 (error)
::assert-err
    int32 -1 <>? (
        "Expected error (-1), got %d" fail
        ;
    )
    drop
    ;

| actual "expected" -- ; compare 0-terminated strings, case-sensitive
::assert-str=
    2dup cmpstr 1? (
        drop
        "Expected '%s', got '%s'" fail
        ;
    )
    3drop
    ;

| actual min -- ; fail if actual < min
::assert>=
    2dup <? (
        drop
        "Expected >= %d, got %d" fail
        ;
    )
    3drop
    ;
