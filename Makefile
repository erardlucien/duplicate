#--- Makefile ---

DIRS := app/ tests/
APP_DIRS := dupl/ main/
TEST_APP_DIRS := $(filter-out main/, $(APP_DIRS))
TEST_SUBDIRS := dupl/ main/ asserts/
BUILDDIR := build/
OBJDIR := $(BUILDDIR)obj/
BINDIR := $(BUILDDIR)bin/
PCHDIR := $(BUILDDIR)pch/

CXX := g++
CXXFLAGS := -g -Wall -Werror -pedantic -O1 -std=c++20 -fno-omit-frame-pointer -pthread -fsanitize=thread -I inc
DEPFLAGS := -MMD -MP
LDFLAGS := -pthread -fsanitize=thread

CXXFLAGS_RELEASE := -g -Wall -Werror -pedantic -O2 -std=c++20 -pthread -I inc
DEPFLAGS_RELEASE := -MMD -MP
LDFLAGS_RELEASE := -pthread

TEST_SRCS := $(foreach sub,$(TEST_APP_DIRS),$(wildcard src/app/$(sub)*.cpp)) \
						 $(foreach sub,$(TEST_SUBDIRS),$(wildcard src/tests/$(sub)*.cpp))
TEST_INCS := $(foreach sub,$(TEST_APP_DIRS),$(wildcard inc/app/$(sub)*.hpp)) \
						 $(foreach sub,$(TEST_SUBDIRS),$(wildcard inc/tests/$(sub)*.hpp))

APP_SRCS := $(foreach sub,$(APP_DIRS),$(wildcard src/app/$(sub)*.cpp))
APP_INCS := $(foreach sub,$(APP_DIRS),$(wildcard inc/app/$(sub)*hpp))

TEST_OBJS := $(patsubst, src/%.cpp, $(OBJDIR)%.o, $(TEST_SRCS))
TEST_PCHS := $(patsubst, inc/%.hpp, $(PCHDIR)%.hpp.gch, $(TEST_INCS))

APP_OBJS := $(patsubst, src/%.cpp, $(OBJDIR)%.o, $(APP_SRCS))
APP_PCHS := $(patsubst, src/%.hpp, $(PCHDIR)%.hpp.gch, $(APP_INCS))

TEST_PCHDIRS := $(sort $(dir $(TEST_PCHS)))
TEST_OBJDIRS := $(sort $(dir $(TEST_OBJS)))

.SECONDEXPANSION:

$(TEST_PCHDIRS) $(TEST_OBJDIRS) $(BINDIR)tests/main/:
	mkdir -p $@

$(TEST_PCHS): $(PCHDIR)%.hpp.gch : inc/%.hpp | $$(@D)/
	$(CXX) $(CXXFLAGS) $(DEPFLAGS) -x c++-header -c $< -o $@

$(TEST_OBJS): $(OBJDIR)%.o : src/%.cpp | $$(@D)/
	$(CXX) -I $(PCHDIR) $(CXXFLAGS) $(DEPFLAGS) -c $< -o $@	

$(BINDIR)tests/main/main: $(TEST_OBJS) | $$(@D)/
	$(CXX) $(LDFLAGS) $^ -o $@

.PHONY: clean
clean:
	rm -rf $(BUILDDIR)

-include -MF $(TEST_OBJS:.o=.d)
-include -MF $(TEST_PCHS:.gch=.d)

# EOF
