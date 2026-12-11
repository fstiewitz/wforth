require see.fth
: throw
?dup if
    (handler) @
    dup 3 cells - @ >r swap
then ;
: (throw) ( a-addr -- )
    dup >r
    2 cells - @ sp!
    r> dup 1 cells - @ (handler) !
    3 cells -
    r> swap rp! >r ;
: (catch)
    sp@ >r
    (handler) @ >r
    rp@ (handler) !
    execute
    r> (handler) !
    r> drop 0 ;
: catch (catch) ?dup if swap (throw) then ;
: (trace)
    rp@ 1 cells -
    base @ >r hex
    ." stack trace" cr
    begin 2dup cell+ > invert while
        1 cells -
        dup @ dup u16. (.p) cr
    repeat 2drop
    ." end stack trace" cr
    r> base ! ;
: catch-trace (catch) ?dup if swap dup (trace) (throw) then ;
hex
: x 2 = throw ;
: y 3 0 do i x loop ;
: z
    ['] y (catch) if
        1 . rp@ . cr
        (throw)
        2 . rp@ . cr
    then ;
: w z 99 . cr ;
w

: x 2 = throw ;
: y 3 0 do i x loop ;
: z
    ['] y catch-trace if
        2 . rp@ . cr
    then ;
: w z 99 . cr ;
w

: x 2 mod throw ;
: y 6 0 do i dup x dup . + loop ;
: z
    0 ['] y (catch) if 2drop 42 else cr . cr then ;
: w z 99 . cr ;
w
bye
