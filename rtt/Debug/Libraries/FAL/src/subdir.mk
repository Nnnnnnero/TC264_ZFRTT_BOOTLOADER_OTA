################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Libraries/FAL/src/fal.c \
../Libraries/FAL/src/fal_flash.c \
../Libraries/FAL/src/fal_partition.c 

COMPILED_SRCS += \
Libraries/FAL/src/fal.src \
Libraries/FAL/src/fal_flash.src \
Libraries/FAL/src/fal_partition.src 

C_DEPS += \
Libraries/FAL/src/fal.d \
Libraries/FAL/src/fal_flash.d \
Libraries/FAL/src/fal_partition.d 

OBJS += \
Libraries/FAL/src/fal.o \
Libraries/FAL/src/fal_flash.o \
Libraries/FAL/src/fal_partition.o 


# Each subdirectory must supply rules for building sources it contributes
Libraries/FAL/src/fal.src: ../Libraries/FAL/src/fal.c Libraries/FAL/src/subdir.mk
	cctc -cs --dep-file="$(*F).d" --misrac-version=2004 -D__CPU__=tc26xb "-fE:/AURIX ZHINENGCHE/Seekfree_TC264_RTThread_Opensource_Library/Debug/TASKING_C_C___Compiler-Include_paths__-I_.opt" --iso=99 --c++14 --language=+volatile --exceptions --anachronisms --fp-model=3 -O0 --tradeoff=4 --compact-max-size=200 -g -Wc-w544 -Wc-w557 -Ctc26xb -Y0 -N0 -Z0 -o "$@" "$<"
Libraries/FAL/src/fal.o: Libraries/FAL/src/fal.src Libraries/FAL/src/subdir.mk
	astc -Og -Os --no-warnings= --error-limit=42 -o  "$@" "$<"
Libraries/FAL/src/fal_flash.src: ../Libraries/FAL/src/fal_flash.c Libraries/FAL/src/subdir.mk
	cctc -cs --dep-file="$(*F).d" --misrac-version=2004 -D__CPU__=tc26xb "-fE:/AURIX ZHINENGCHE/Seekfree_TC264_RTThread_Opensource_Library/Debug/TASKING_C_C___Compiler-Include_paths__-I_.opt" --iso=99 --c++14 --language=+volatile --exceptions --anachronisms --fp-model=3 -O0 --tradeoff=4 --compact-max-size=200 -g -Wc-w544 -Wc-w557 -Ctc26xb -Y0 -N0 -Z0 -o "$@" "$<"
Libraries/FAL/src/fal_flash.o: Libraries/FAL/src/fal_flash.src Libraries/FAL/src/subdir.mk
	astc -Og -Os --no-warnings= --error-limit=42 -o  "$@" "$<"
Libraries/FAL/src/fal_partition.src: ../Libraries/FAL/src/fal_partition.c Libraries/FAL/src/subdir.mk
	cctc -cs --dep-file="$(*F).d" --misrac-version=2004 -D__CPU__=tc26xb "-fE:/AURIX ZHINENGCHE/Seekfree_TC264_RTThread_Opensource_Library/Debug/TASKING_C_C___Compiler-Include_paths__-I_.opt" --iso=99 --c++14 --language=+volatile --exceptions --anachronisms --fp-model=3 -O0 --tradeoff=4 --compact-max-size=200 -g -Wc-w544 -Wc-w557 -Ctc26xb -Y0 -N0 -Z0 -o "$@" "$<"
Libraries/FAL/src/fal_partition.o: Libraries/FAL/src/fal_partition.src Libraries/FAL/src/subdir.mk
	astc -Og -Os --no-warnings= --error-limit=42 -o  "$@" "$<"

clean: clean-Libraries-2f-FAL-2f-src

clean-Libraries-2f-FAL-2f-src:
	-$(RM) Libraries/FAL/src/fal.d Libraries/FAL/src/fal.o Libraries/FAL/src/fal.src Libraries/FAL/src/fal_flash.d Libraries/FAL/src/fal_flash.o Libraries/FAL/src/fal_flash.src Libraries/FAL/src/fal_partition.d Libraries/FAL/src/fal_partition.o Libraries/FAL/src/fal_partition.src

.PHONY: clean-Libraries-2f-FAL-2f-src

