set pagination off
set debuginfod enabled off

b range.c:22

set $counter = 0
command 1
    silent
    set $counter = $counter + 1
    if $counter >= 28 && $counter <= 35
        printf "@@@ M=%d, N=%d, S=%d, i=%d\n", M, N, S, i
    end
    cont
end

run -100 100 3 > /dev/null
quit