OPENSCAD ?= openscad
FORMAT ?= 3mf
BUILD := build
RULES := $(BUILD)/exports-$(FORMAT).mk

# One OpenSCAD per core; `make -j1` runs them one at a time.
MAKEFLAGS += -j$(shell nproc)

.PHONY: all clean
all: exports

# Skip generating rules when the only goal is clean; `make clean all` still builds.
ifneq ($(MAKECMDGOALS),clean)
include $(RULES)
-include $(BUILD)/*.d
endif

$(RULES): $(wildcard *.scad) $(wildcard *.json) tools/exports.py | $(BUILD)
	python3 tools/exports.py $(OPENSCAD) $(BUILD) $(FORMAT) > $@.tmp && mv $@.tmp $@

.PHONY: exports
exports: $(EXPORTS)

# Committed for the README, so not part of the default goal.
.PHONY: illustrations
illustrations: $(ILLUSTRATIONS)

$(BUILD):
	mkdir -p $@

clean:
	rm -rf $(BUILD)
