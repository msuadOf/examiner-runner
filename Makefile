WORK_DIR=workdir

EXAMINER=examiner
MRA_TOOLS=mra_tools

# MRA_TOOLS_VERSION=v8.6
MRA_TOOLS_VERSION=v8.2

EXAMINER_DIR=$(WORK_DIR)/$(EXAMINER)
MRA_TOOLS_DIR=$(WORK_DIR)/$(MRA_TOOLS)

ifeq ($(wildcard $(EXAMINER_DIR)/README.md),)
  $(shell git clone git@github.com:msuadOf/examiner.git $(EXAMINER_DIR))
endif

ifeq ($(wildcard $(MRA_TOOLS_DIR)/README.md),)
  $(shell git clone git@github.com:alastairreid/mra_tools.git $(MRA_TOOLS_DIR))
endif

all:
	echo "Makefile for examiner-runner"

init-mra_tools-v8.2:
	cd $(MRA_TOOLS_DIR) \
		&& git checkout 6aaabc0974bf13bf81c7f8838cb14f69f4a4bc95 \
		&& mkdir -p v8.2 \
		&& cd v8.2 \
		&& wget https://developer.arm.com/-/media/developer/products/architecture/armv8-a-architecture/ARMv82A-SysReg-00bet3.1.tar.gz \
    	&& wget https://developer.arm.com/-/media/developer/products/architecture/armv8-a-architecture/A64_v82A_ISA_xml_00bet3.1.tar.gz \
    	&& wget https://developer.arm.com/-/media/developer/products/architecture/armv8-a-architecture/AArch32_v82A_ISA_xml_00bet3.1.tar.gz \
    	&& tar zxf ARMv82A-SysReg-00bet3.1.tar.gz SysReg_v82A_xml-00bet3.1.tar.gz \
    	&& tar zxf SysReg_v82A_xml-00bet3.1.tar.gz SysReg_v82A_xml-00bet3.1 \
    	&& tar zxf A64_v82A_ISA_xml_00bet3.1.tar.gz ISA_v82A_A64_xml_00bet3.1 \
    	&& tar zxf AArch32_v82A_ISA_xml_00bet3.1.tar.gz ISA_v82A_AArch32_xml_00bet3.1 


init-mra_tools-v8.6:
	cd $(MRA_TOOLS_DIR) \
		&& git checkout 81789536d7d2b036e588ec4f3d65bd635ff3e4c4 \
		&& mkdir -p v8.6 \
		&& cd v8.6 \
		&& wget https://developer.arm.com/-/media/developer/products/architecture/armv8-a-architecture/2019-12/SysReg_xml_v86A-2019-12.tar.gz \
		&& wget https://developer.arm.com/-/media/developer/products/architecture/armv8-a-architecture/2019-12/A64_ISA_xml_v86A-2019-12.tar.gz \
		&& wget https://developer.arm.com/-/media/developer/products/architecture/armv8-a-architecture/2019-12/AArch32_ISA_xml_v86A-2019-12.tar.gz \
		&& tar zxf A64_ISA_xml_v86A-2019-12.tar.gz \
		&& tar zxf AArch32_ISA_xml_v86A-2019-12.tar.gz \
		&& tar zxf SysReg_xml_v86A-2019-12.tar.gz 
# 		\
# 		&& cd .. \
# 		&& make all
	
init: init-mra_tools-$(MRA_TOOLS_VERSION)

ins-v8.6-A64:
	mkdir -p out/
	python $(EXAMINER_DIR)/test-generator/instrs2asl.py \
		--altslicesyntax \
        --demangle \
        --verbose \
		-o out/arch \
		--arch AArch64 \
		--encoding A32 \
		$(realpath $(MRA_TOOLS_DIR)/v8.6/ISA_A64_xml_v86A-2019-12)
ins-v8.2-A64:
	mkdir -p out/
	python $(EXAMINER_DIR)/test-generator/instrs2asl.py \
		'--altslicesyntax' \
        '--demangle' \
        '--verbose' \
		--sail_asts out/sail_asts \
		-o out/arch \
		--arch AArch64 \
		--encoding A32 \
		$(realpath $(MRA_TOOLS_DIR)/v8.2/ISA_v82A_A64_xml_00bet3.1)
ins-v8.2-A32:
	mkdir -p out/
	python $(EXAMINER_DIR)/test-generator/instrs2asl.py \
		'--altslicesyntax' \
        '--demangle' \
        '--verbose' \
		-o out/arch \
		--arch AArch32 \
		--encoding A32 \
		$(realpath $(MRA_TOOLS_DIR)/v8.2/ISA_v82A_AArch32_xml_00bet3.1)

ins:ins-$(MRA_TOOLS_VERSION)-A64

clean:
	rm -rf out/
	rm -rf $(MRA_TOOLS_DIR)/$(MRA_TOOLS_VERSION)
distclean: clean
	rm -rf $(MRA_TOOLS_DIR)/