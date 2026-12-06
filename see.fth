: (string-word) parse-name postpone sliteral ; immediate
: (see-addr) 16 u.r space ;
: u16. 16 u.r space ;
: s16. 16 .r space ;
: in-base
    base @ >r base ! execute r> base ! ;
: (closest-word-in-list) ( c-addr wid -- nt | 0 )
    @
    begin
        2dup < invert if nip exit then
        @
    again ;
[defined] (wordlists) [if]
: (closest-word) ( c-addr -- nt )
    (wordlists) cell+ dup @ swap cell+ swap
    0 >r
    begin ?dup while >r \ c-addr wlp r: ... n l
        2dup @ (closest-word-in-list) ?dup if
            r> r> rot >r 1+ >r >r
        then
        r> 1- swap cell+ swap
    repeat 2drop
    ['] forth-wordlist r> begin ?dup while
        swap r> max swap 1-
    repeat ;
[else]
: (closest-word) ( c-addr -- nt )
    get-current (closest-word-in-list)
    dup 0= if drop ['] forth-wordlist then ;
[then]
: (.p) ( c-addr -- )
    dup ['] forth-wordlist here within if
        dup (closest-word) dup rot swap -
        dup 16 < if
            swap s" name:" type name>string type
        else
            16 - swap name>string type
        then
        ?dup if
            43 emit
            .
        then
        space
        exit
    then
    u. ;
: decompile ( a-addr -- u u 0 | 1 )
    dup (see-addr)
    dup @
    dup ['] forth-wordlist here within 0= if
        nip 63 emit space u16. cr
        -1 exit
    then
    case
['] exit of 87 emit space s" exit" type cr drop 1 endof
['] (push) of 80 emit space cell+ @ (.p) cr 3 cells 2 cells 0 endof
['] (str) of
    34 emit space
    cell+ dup @ 2dup swap cell+ swap type 34 emit nip cr
    2 cells + aligned dup 0 endof
['] (br) of 66 emit space cell+ dup @ swap over + u16. cr cell+ 2 cells 0 endof
['] (jmp) of 74 emit space cell+ dup @ swap over + 1 cells - u16. cr cell+ 2 cells 0 endof
87 emit space 2 cells - name>string type cr drop 1 cells 1 cells 0 exit
    endcase ;
: (see) ( xt -- )
    dup (see-addr)
    dup @ dup ['] create @ <> if
        63 emit space
        u16. cr drop exit
    then
    drop 
    1 cells +
    58 emit space
    dup 3 cells - name>string type cr
    dup cell+ begin
        2dup <
    while
        over decompile ?dup if
            -1 = if 2drop exit then
            swap cell+ swap
        else
            over 0< if
                nip rot + swap
            else
                >r rot dup >r
                + cell+ max r> r> + swap
            then
        then
    repeat 2drop ;
: see ' ['] (see) 16 in-base ;
