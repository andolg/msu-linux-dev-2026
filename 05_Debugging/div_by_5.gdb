set pagination off
set debuginfod enabled off
b range.c:22 if i % 5 == 0
command 1
    silent
    printf "@@@ M=%d, N=%d, S=%d, i=%d\n", M, N, S, i
    cont
end

run 1 12 > /dev/null
quit