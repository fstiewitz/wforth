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
    ['] y catch-trace ?dup if
        . cr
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
