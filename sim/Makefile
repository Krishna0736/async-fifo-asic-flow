SIM ?= icarus
TOPLEVEL_LANG ?= verilog
COMPILE_ARGS += -DCOCOTB_SIM

# Saare modules ko include karna zaroori hai
VERILOG_SOURCES += $(PWD)/async_fifo.v \
                   $(PWD)/fifomem.v \
                   $(PWD)/rptr_empty.v \
                   $(PWD)/wptr_full.v \
                   $(PWD)/sync_r2w.v \
                   $(PWD)/sync_w2r.v

TOPLEVEL = async_fifo
MODULE = test_fifo

include $(shell cocotb-config --makefiles)/Makefile.sim
