#include <stdio.h>
#include <stdlib.h>

int main(int argc, char *argv[]) {
    int M = 0, N = 0, S = 1;
    if(argc > 1) {
        if (argc == 2) {
            N = strtol(argv[1], NULL, 10);
        } else if (argc == 3) {
            M = strtol(argv[1], NULL, 10);
            N = strtol(argv[2], NULL, 10);
        } else if (argc == 4) {
            M = strtol(argv[1], NULL, 10);
            N = strtol(argv[2], NULL, 10);
            S = strtol(argv[3], NULL, 10);
        }
        
        if (S == 0) {
            return 1;
        }
        for (int i = M; (S > 0 ? i < N : i > N); i += S) {
            printf("%d\n", i);
        }
    }
    else
        fprintf(stderr, "Generate arithmetic progression. Usage:\n"
            "  %s N      produces [0, 1, ... N-1];\n"
            "  %s M N    produces [M, M+1, ... N-1];\n"
            "  %s M N S  produces [M, M+S, M+2S, ... N-1].\n", argv[0], argv[0], argv[0]);
    return 0;
}
