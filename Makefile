WORK_DIR=workdir

EXAMINER=examiner
MRA_TOOLS=mra_tools

EXAMINER_DIR=$(WORK_DIR)/$(EXAMINER)
MRA_TOOLS_DIR=$(WORK_DIR)/$(MRA_TOOLS)

ifeq ($(wildcard $(EXAMINER_DIR)/README.md),)
  $(shell git clone git@github.com:valour01/examiner.git $(EXAMINER_DIR))
endif

ifeq ($(wildcard $(MRA_TOOLS_DIR)/README.md),)
  $(shell git clone git@github.com:alastairreid/mra_tools.git $(MRA_TOOLS_DIR))
endif

all:
	echo "Makefile for examiner-runner"

ins:
	python examiner