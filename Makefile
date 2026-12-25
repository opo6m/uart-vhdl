# Which simulator: ghdl (Linux/WSL) or nvc (macOS). Override with: make SIM=nvc
SIM ?= ghdl
TOPLEVEL_LANG = vhdl

VHDL_SOURCES = $(PWD)/baud_tick.vhd
COCOTB_TOPLEVEL = baud_tick
COCOTB_TEST_MODULES = test_baud_tick

include $(shell cocotb-config --makefiles)/Makefile.sim

