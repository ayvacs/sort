CC = gcc
CFLAGS = -Wall -Wextra -O2 -Iinclude -MMD -MP
AR = ar
ARFLAGS = rcs

SRC = src
DIST = dist
TARGET = $(DIST)/libsort.a
TESTER = tester

SRCS = $(filter-out $(SRC)/tester.c, $(wildcard $(SRC)/*.c))
OBJS = $(patsubst $(SRC)/%.c, $(DIST)/%.o, $(SRCS))
DEPS = $(OBJS:.o=.d) $(TESTER).d

.PHONY: all clean

all: $(TARGET)

$(TARGET): $(OBJS)
	$(AR) $(ARFLAGS) $@ $^

$(DIST)/%.o: $(SRC)/%.c | $(DIST)
	$(CC) $(CFLAGS) -c $< -o $@

$(TESTER): $(SRC)/tester.c $(TARGET)
	$(CC) $(CFLAGS) $< -L$(DIST) -lsort -o $@

$(DIST):
	mkdir -p $@

-include $(DEPS)

clean:
	rm -rf $(DIST) $(TESTER) $(TESTER).d
