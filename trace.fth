: throw
?dup if
    (errno) !
    (handler) @ 2 cells -
    dup cell+ @ (handler) !
    dup >r @ sp! drop r>
    dup 1 cells - @ >r
    (errno) @
then ;
: (throw) ( rp -- )
    r> swap rp! r> drop >r ;
: (catch)
    sp@ >r
    (handler) @ >r
    rp@ (handler) !
    execute
    r> (handler) !
    r> drop 0 ;
: catch (catch) ?dup if swap (throw) then ;

: x 2 = throw ;
: y 3 0 do i x loop ;
: z
    ['] y catch if
        2 . rp@ . cr
    then ;
: w z 99 . cr ;
w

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
bye
