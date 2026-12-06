: (string-word) parse-name postpone sliteral ; immediate
: (see-addr) 16 u.r space ;
: u16. 16 u.r space ;
: s16. 16 .r space ;
: in-base
    base @ >r base ! execute r> base ! ;
: decompile ( a-addr -- u u 0 | 1 )
    dup (see-addr)
    dup @ case
['] exit of 87 emit space s" exit" type cr drop 1 endof
['] (push) of 80 emit space cell+ @ u16. cr 3 cells 2 cells 0 endof
['] (str) of
    34 emit space
    cell+ dup @ 2dup swap cell+ swap type 34 emit nip cr
    2 cells + aligned dup 0 endof
['] (br) of 66 emit space cell+ @ dup ['] s16. 10 in-base cr cell+ 2 cells 0 endof
['] (jmp) of 74 emit space cell+ @ dup ['] s16. 10 in-base cr cell+ 2 cells 0 endof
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
        over decompile if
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
