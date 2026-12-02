#--- Makefile ---

DIRS := app/ tests/
APP_DIRS := 	dupl/ main/
TEST_APP_DIRS := $(filter-out, main/, $(APP_DIRS))
TEST_SUBDIRS := dupl/ main/ asserts/
BUILDDIR := build/
OBJDIR := $(BUILDDIR)obj/
BINDIR := $(BUILDDIR)bin/
PCHDIR := $(BUILDDIR)pch/

CXX := g++
CXXFLAGS := -g -Wall -Werror -pedantic -O1 -std=c++20 -fno-omit-frame-pointer -pthread -fsanitize=thread -I inc
DEPFLAGS := -MMD -MP
LDFLAGS := -pthread -fsanitize=thread

TEST_SRCS := $(foreach sub,$(TEST_APP_DIRS),$(wildcard src/app/$(sub)*.cpp)) \
						 $(foreach sub,$(TEST_SUBDIRS),$(wildcard src/tests/$(sub)*.cpp))
TEST_INCS := $(foreach sub,$(TEST_APP_DIRS),$(wildcard inc/app/$(sub)*.hpp)) \
						 $(foreach sub,$(TEST_SUBDIRS),$(wildcard inc/tests/$(sub)*.hpp))

.PHONY: clean
clean:
	rm -rf $(BUILDDIR)
# EOF
