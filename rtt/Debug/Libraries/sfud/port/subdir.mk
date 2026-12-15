################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Libraries/sfud/port/sfud_port.c 

COMPILED_SRCS += \
Libraries/sfud/port/sfud_port.src 

C_DEPS += \
Libraries/sfud/port/sfud_port.d 

OBJS += \
Libraries/sfud/port/sfud_port.o 


# Each subdirectory must supply rules for building sources it contributes
Libraries/sfud/port/sfud_port.src: ../Libraries/sfud/port/sfud_port.c Libraries/sfud/port/subdir.mk
	cctc -cs --dep-file="$(*F).d" --misrac-version=2004 -D__CPU__=tc26xb "-fE:/AURIX ZHINENGCHE/Seekfree_TC264_RTThread_Opensource_Library/Debug/TASKING_C_C___Compiler-Include_paths__-I_.opt" --iso=99 --c++14 --language=+volatile --exceptions --anachronisms --fp-model=3 -O0 --tradeoff=4 --compact-max-size=200 -g -Wc-w544 -Wc-w557 -Ctc26xb -Y0 -N0 -Z0 -o "$@" "$<"
Libraries/sfud/port/sfud_port.o: Libraries/sfud/port/sfud_port.src Libraries/sfud/port/subdir.mk
	astc -Og -Os --no-warnings= --error-limit=42 -o  "$@" "$<"

clean: clean-Libraries-2f-sfud-2f-port

clean-Libraries-2f-sfud-2f-port:
	-$(RM) Libraries/sfud/port/sfud_port.d Libraries/sfud/port/sfud_port.o Libraries/sfud/port/sfud_port.src

.PHONY: clean-Libraries-2f-sfud-2f-port

