################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../CODE/fal_flash_onchip.c \
../CODE/fal_flash_sfud_port.c \
../CODE/sfud_port_1.c 

COMPILED_SRCS += \
CODE/fal_flash_onchip.src \
CODE/fal_flash_sfud_port.src \
CODE/sfud_port_1.src 

C_DEPS += \
CODE/fal_flash_onchip.d \
CODE/fal_flash_sfud_port.d \
CODE/sfud_port_1.d 

OBJS += \
CODE/fal_flash_onchip.o \
CODE/fal_flash_sfud_port.o \
CODE/sfud_port_1.o 


# Each subdirectory must supply rules for building sources it contributes
CODE/fal_flash_onchip.src: ../CODE/fal_flash_onchip.c CODE/subdir.mk
	cctc -cs --dep-file="$(*F).d" --misrac-version=2004 -D__CPU__=tc26xb "-fE:/AURIX ZHINENGCHE/Seekfree_TC264_RTThread_Opensource_Library/Debug/TASKING_C_C___Compiler-Include_paths__-I_.opt" --iso=99 --c++14 --language=+volatile --exceptions --anachronisms --fp-model=3 -O0 --tradeoff=4 --compact-max-size=200 -g -Wc-w544 -Wc-w557 -Ctc26xb -Y0 -N0 -Z0 -o "$@" "$<"
CODE/fal_flash_onchip.o: CODE/fal_flash_onchip.src CODE/subdir.mk
	astc -Og -Os --no-warnings= --error-limit=42 -o  "$@" "$<"
CODE/fal_flash_sfud_port.src: ../CODE/fal_flash_sfud_port.c CODE/subdir.mk
	cctc -cs --dep-file="$(*F).d" --misrac-version=2004 -D__CPU__=tc26xb "-fE:/AURIX ZHINENGCHE/Seekfree_TC264_RTThread_Opensource_Library/Debug/TASKING_C_C___Compiler-Include_paths__-I_.opt" --iso=99 --c++14 --language=+volatile --exceptions --anachronisms --fp-model=3 -O0 --tradeoff=4 --compact-max-size=200 -g -Wc-w544 -Wc-w557 -Ctc26xb -Y0 -N0 -Z0 -o "$@" "$<"
CODE/fal_flash_sfud_port.o: CODE/fal_flash_sfud_port.src CODE/subdir.mk
	astc -Og -Os --no-warnings= --error-limit=42 -o  "$@" "$<"
CODE/sfud_port_1.src: ../CODE/sfud_port_1.c CODE/subdir.mk
	cctc -cs --dep-file="$(*F).d" --misrac-version=2004 -D__CPU__=tc26xb "-fE:/AURIX ZHINENGCHE/Seekfree_TC264_RTThread_Opensource_Library/Debug/TASKING_C_C___Compiler-Include_paths__-I_.opt" --iso=99 --c++14 --language=+volatile --exceptions --anachronisms --fp-model=3 -O0 --tradeoff=4 --compact-max-size=200 -g -Wc-w544 -Wc-w557 -Ctc26xb -Y0 -N0 -Z0 -o "$@" "$<"
CODE/sfud_port_1.o: CODE/sfud_port_1.src CODE/subdir.mk
	astc -Og -Os --no-warnings= --error-limit=42 -o  "$@" "$<"

clean: clean-CODE

clean-CODE:
	-$(RM) CODE/fal_flash_onchip.d CODE/fal_flash_onchip.o CODE/fal_flash_onchip.src CODE/fal_flash_sfud_port.d CODE/fal_flash_sfud_port.o CODE/fal_flash_sfud_port.src CODE/sfud_port_1.d CODE/sfud_port_1.o CODE/sfud_port_1.src

.PHONY: clean-CODE

