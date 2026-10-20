GENERATES = range range_test range_gdb_out
TRASH = *.o *~ o.*
DESTDIR ?= $(HOME)/tmp/05_Debugging
BINDIR ?= /usr/bin

range: range.c
	cc -O0 -g -o $@ range.c 

install: range
	install -D -m 755 range "$(DESTDIR)$(BINDIR)/range"

test: range
	@set -e; \
	echo "Testing variables at elements divisible by 5"; \
	gdb --batch --quiet -x div_by_5.gdb ./range > range_gdb_out; \
	grep '^@@@' range_gdb_out > range_test; \
	if cmp range_test div_by_5_expected.txt; then \
		echo "Passed"; \
	else \
		echo "Failed"; \
		exit 1; \
	fi;
	@set -e; \
	echo "Testing variables at steps 28, 29, 30, 31, 32, 33, 34, and 35"; \
	gdb --batch --quiet -x elements_28_to_35.gdb ./range > range_gdb_out; \
	grep '^@@@' range_gdb_out > range_test; \
	if cmp range_test elements_28_to_35_expected.txt; then \
		echo "Passed"; \
	else \
		echo "Failed"; \
		exit 1; \
	fi;

.PHONY: clean test
clean:
	rm -f $(TRASH) $(GENERATES)