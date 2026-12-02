OPENSCAD ?= openscad
FORMAT ?= 3mf
BUILD := build
RULES := $(BUILD)/exports-$(FORMAT).mk

.PHONY: all clean
all: exports

ifneq ($(MAKECMDGOALS),clean)
include $(RULES)
-include $(BUILD)/*.d
endif

$(RULES): $(wildcard *.scad) $(wildcard *.json) tools/exports.py | $(BUILD)
	python3 tools/exports.py $(OPENSCAD) $(BUILD) $(FORMAT) > $@.tmp && mv $@.tmp $@

.PHONY: exports
exports: $(EXPORTS)

$(BUILD):
	mkdir -p $@

clean:
	rm -rf $(BUILD)
