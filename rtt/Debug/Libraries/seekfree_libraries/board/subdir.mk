################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Libraries/seekfree_libraries/board/board.c 

COMPILED_SRCS += \
Libraries/seekfree_libraries/board/board.src 

C_DEPS += \
Libraries/seekfree_libraries/board/board.d 

OBJS += \
Libraries/seekfree_libraries/board/board.o 


# Each subdirectory must supply rules for building sources it contributes
Libraries/seekfree_libraries/board/board.src: ../Libraries/seekfree_libraries/board/board.c Libraries/seekfree_libraries/board/subdir.mk
	cctc -cs --dep-file="$(*F).d" --misrac-version=2004 -D__CPU__=tc26xb "-fE:/AURIX ZHINENGCHE/Seekfree_TC264_RTThread_Opensource_Library/Debug/TASKING_C_C___Compiler-Include_paths__-I_.opt" --iso=99 --c++14 --language=+volatile --exceptions --anachronisms --fp-model=3 -O0 --tradeoff=4 --compact-max-size=200 -g -Wc-w544 -Wc-w557 -Ctc26xb -Y0 -N0 -Z0 -o "$@" "$<"
Libraries/seekfree_libraries/board/board.o: Libraries/seekfree_libraries/board/board.src Libraries/seekfree_libraries/board/subdir.mk
	astc -Og -Os --no-warnings= --error-limit=42 -o  "$@" "$<"

clean: clean-Libraries-2f-seekfree_libraries-2f-board

clean-Libraries-2f-seekfree_libraries-2f-board:
	-$(RM) Libraries/seekfree_libraries/board/board.d Libraries/seekfree_libraries/board/board.o Libraries/seekfree_libraries/board/board.src

.PHONY: clean-Libraries-2f-seekfree_libraries-2f-board

