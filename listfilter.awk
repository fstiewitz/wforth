BEGIN {
    split(LISTS, L0)
    for(x in L0) L[L0[x]] = 1
}
{
    if($1 in X) next
    if(NF <= 2) {X[$1]=1; print $2; next}
    for(i=3;i<=NF;++i) {
        if(!($(i) in L)) next
    }
    X[$1]=1
    print $2
}
