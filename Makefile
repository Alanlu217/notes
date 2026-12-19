#   make          build every main.typ whose output is out of date
#   make index    generate browsable index.html files under out/ (Python)
#   make site     all + index
#   make clean    remove out/
#
# Output layout: every note <dir>/main.typ -> out/<dir>/<basename dir>.pdf
# The root ./main.typ -> out/<root folder name>.pdf

.DEFAULT_GOAL := all
.PHONY: all index site clean

TYPST    ?= typst
MAKEFILE := $(firstword $(MAKEFILE_LIST))
ROOTNAME := $(notdir $(CURDIR))

PRUNE := \( -path ./out -o -name .git \) -prune -o

# Make can't handle spaces in filenames, so fail loudly instead of misbuilding
SPACED := $(shell find . $(PRUNE) -name main.typ -path '* *' -print)
ifneq ($(SPACED)$(word 2,$(ROOTNAME)),)
$(error Spaces in paths are not supported: $(SPACED) $(CURDIR))
endif

SOURCES  := $(shell find . $(PRUNE) -name main.typ -print | sed 's|^\./||' | sort)
NOTEDIRS := $(patsubst %/main.typ,%,$(patsubst main.typ,.,$(SOURCES)))

is_root = $(filter .,$(1))
src     = $(if $(call is_root,$(1)),,$(1)/)main.typ
out     = $(if $(call is_root,$(1)),out/$(ROOTNAME).pdf,out/$(1)/$(notdir $(1)).pdf)

OUTPUTS :=

# Exact dependencies come from typst's --make-deps (a .d file next to each
# PDF, included below). The Makefile is a prerequisite so flag changes rebuild.
define note_rule
OUTPUTS += $(call out,$(1))
$(call out,$(1)): $(call src,$(1)) $(MAKEFILE)
	@mkdir -p $$(@D)
	@echo "typst c $(call src,$(1)) $$@"
	@$(TYPST) c $(call src,$(1)) $$@ --make-deps $$(@:.pdf=.d)
endef

$(foreach d,$(NOTEDIRS),$(eval $(call note_rule,$(d))))

-include $(OUTPUTS:.pdf=.d)

all: $(OUTPUTS)

index:
	@python3 index.py

# Build PDFs and generate the browsable index
site: all index

# Remove all build outputs
clean:
	@rm -rf out
