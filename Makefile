CC = gcc
CCFLAGS = -Wall -Wshadow -O2
LFLAGS = -lm

.PHONY = all clean

all: smoke smoke_pr

smoke: smoke.c tinyexpr.c
	$(CC) $(CCFLAGS) -o $@ $^ $(LFLAGS)
	./$@

smoke_pr: smoke.c tinyexpr.c
	$(CC) $(CCFLAGS) -DTE_POW_FROM_RIGHT -DTE_NAT_LOG -o $@ $^ $(LFLAGS)
	./$@

clean:
	rm -f *.o *.exe smoke_pr smoke
