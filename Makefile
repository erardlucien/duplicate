#--- Makefile ---

DIRS = app tests
TEST_BUILDS = $(addprefix build/bin/, $(DIRS))
INC_DIRS = $(addsuffix /inc, $(DIRS))
SRC_DIRS = $(addsuffix /src, $(DIRS))
PCH_DIRS = $(addprefix build/pch/, $(DIRS))
OBJ_DIRS = $(addprefix build/obj/, $(DIRS))
CXX = g++
CXXFLAGS = -g -Wall -Werror -pedantic -O1 -std=c++20 -fno-omit-frame-pointer -pthread -fsanitize=thread
LDFLAGS = -pthread -fsanitize=thread
define PCH_RULE
build/pch/$(1)/%.h.gch: $(1)/inc/%.h | $(PCH_DIRS)/$(1)
	$(CXX) -I inc $(CXXFLAGS) -x c++-header -c $$< -o $$@
endef
define OBJ_RULE
build/obj/$(1)/%.o: $(1)/src/%.h | $(OBJ_DIRS)/$(1)
	$(CXX) -I	inc $(CXXFLAGS) -x -c $$< -o $$@
endef
$(foreach dir,$(DIRS),$(eval $(call PCH_RULE,$(dir))))
$(foreach dir,$(DIRS),$(eval $(call OBJ_RULE,$(dir))))
dirs:
	mkdir -p $(DIRS) $(INC_DIRS) $(SRC_DIRS)
$(TEST_BUILDS) $(PCH_DIRS) $(OBJ_DIRS):
	mkdir -p $@
.PHONY: clean
clean:
	rm -rf build/
# EOF
