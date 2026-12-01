#--- Makefile ---

DIRS := app/ tests/
SUBDIRS := dupl/ main/
BUILDDIR := build/
OBJDIR := $(BUILDDIR)obj/
BINDIR := $(BUILDDIR)bin/
PCHDIR := $(BUILDDIR)pch/

CXX := g++
CXXFLAGS := -g -Wall -Werror -pedantic -O1 -std=c++20 -fno-omit-frame-pointer -pthread -fsanitize=thread
DEPFLAGS := -MMD -MP
LDFLAGS := -pthread -fsanitize=thread

.PHONY: clean
clean:
	rm -rf $(BUILDDIR)
# EOF
