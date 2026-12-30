PYTHON ?= python3
PHYS_PYTHON ?= $(COMMUNITY)/.venv/bin/python
ANALOGLIB ?= ../ics55_ecos_analoglib
CMP ?= ../ics55_ecos_cmp
BGR ?= ../ics55_ecos_bgr
NGSPICE ?= ngspice
XSCHEM ?= xschem
IVERILOG ?= iverilog
VVP ?= vvp
YOSYS ?= yosys
JOBS ?= 8
export PYTHONPATH := $(CURDIR):$(abspath $(CMP)):$(abspath $(ANALOGLIB)):$(abspath $(BGR)):$(COMMUNITY)/tech/klayout/python:$(PYTHONPATH)
export TOP MODEL COMMUNITY NGSPICE XSCHEM XSCHEM_SHAREDIR XSCHEMRC JOBS
.PHONY: test digital generate schematic layout pv pex pvt mc post package verify

test: digital
	$(PYTHON) -m monitor_release test

# Behavioral models remain simulation-only. Check the physical interface separately.
digital:
	mkdir -p build
	$(IVERILOG) $(IVFLAGS) -g2012 -s model_tb -o build/model.vvp rtl/$(TOP).v rtl/$(TOP)_mv.sv tests/model_tb.sv
	$(VVP) build/model.vvp > build/model.txt
	$(YOSYS) -q -p 'read_verilog -sv -lib rtl/$(TOP).v; hierarchy -check -top $(TOP)'

generate:
	$(PYTHON) reference.py

schematic: generate
	$(PYTHON) -c 'from schematic import check; from reference import design; check([design().cell()],".")'

layout:
	$(PHYS_PYTHON) -m monitor_layout
	$(PHYS_PYTHON) -m ref_interface
	$(YOSYS) -q -p 'read_liberty -lib build/physical/$(TOP).lib'

pv: layout
	bash $(ANALOGLIB)/pv.sh

pex: pv
	$(PHYS_PYTHON) -m pex
	$(PHYS_PYTHON) -m connectivity
	$(PHYS_PYTHON) -m reduce

pvt mc:
	$(PYTHON) $(SCREEN) $@
post: pex
	$(PYTHON) $(SCREEN) post

package: schematic pvt mc post digital
	$(PYTHON) -m monitor_release package

verify: test package
