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

| actual fixture
::assert=
    <>? (
        "Expected different value from %d" .println
        1 libc-exit
        ;
    )
    drop
    ;
