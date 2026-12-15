################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Libraries/sfud/src/sfud.c \
../Libraries/sfud/src/sfud_sfdp.c 

COMPILED_SRCS += \
Libraries/sfud/src/sfud.src \
Libraries/sfud/src/sfud_sfdp.src 

C_DEPS += \
Libraries/sfud/src/sfud.d \
Libraries/sfud/src/sfud_sfdp.d 

OBJS += \
Libraries/sfud/src/sfud.o \
Libraries/sfud/src/sfud_sfdp.o 


# Each subdirectory must supply rules for building sources it contributes
Libraries/sfud/src/sfud.src: ../Libraries/sfud/src/sfud.c Libraries/sfud/src/subdir.mk
	cctc -cs --dep-file="$(*F).d" --misrac-version=2004 -D__CPU__=tc26xb "-fE:/AURIX ZHINENGCHE/Seekfree_TC264_RTThread_Opensource_Library/Debug/TASKING_C_C___Compiler-Include_paths__-I_.opt" --iso=99 --c++14 --language=+volatile --exceptions --anachronisms --fp-model=3 -O0 --tradeoff=4 --compact-max-size=200 -g -Wc-w544 -Wc-w557 -Ctc26xb -Y0 -N0 -Z0 -o "$@" "$<"
Libraries/sfud/src/sfud.o: Libraries/sfud/src/sfud.src Libraries/sfud/src/subdir.mk
	astc -Og -Os --no-warnings= --error-limit=42 -o  "$@" "$<"
Libraries/sfud/src/sfud_sfdp.src: ../Libraries/sfud/src/sfud_sfdp.c Libraries/sfud/src/subdir.mk
	cctc -cs --dep-file="$(*F).d" --misrac-version=2004 -D__CPU__=tc26xb "-fE:/AURIX ZHINENGCHE/Seekfree_TC264_RTThread_Opensource_Library/Debug/TASKING_C_C___Compiler-Include_paths__-I_.opt" --iso=99 --c++14 --language=+volatile --exceptions --anachronisms --fp-model=3 -O0 --tradeoff=4 --compact-max-size=200 -g -Wc-w544 -Wc-w557 -Ctc26xb -Y0 -N0 -Z0 -o "$@" "$<"
Libraries/sfud/src/sfud_sfdp.o: Libraries/sfud/src/sfud_sfdp.src Libraries/sfud/src/subdir.mk
	astc -Og -Os --no-warnings= --error-limit=42 -o  "$@" "$<"

clean: clean-Libraries-2f-sfud-2f-src

clean-Libraries-2f-sfud-2f-src:
	-$(RM) Libraries/sfud/src/sfud.d Libraries/sfud/src/sfud.o Libraries/sfud/src/sfud.src Libraries/sfud/src/sfud_sfdp.d Libraries/sfud/src/sfud_sfdp.o Libraries/sfud/src/sfud_sfdp.src

.PHONY: clean-Libraries-2f-sfud-2f-src

