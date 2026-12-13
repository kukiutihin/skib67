BUILD_DIR ?= build
SRC       ?= app/app.skib67

SRC_ABS   := $(abspath $(SRC))
SRC_DIR   := $(dir $(SRC_ABS))
TARGET    := $(basename $(notdir $(SRC_ABS)))
LL_OUT    := $(TARGET).ll
EXE_OUT   := $(BUILD_DIR)/$(TARGET).out

SKIBC     := $(BUILD_DIR)/skib67c/skibc
SIM_LIB   = $(shell find $(BUILD_DIR)/sim -maxdepth 1 \( -name 'libsim.a' -o -name 'libsim.dylib' \) | head -n 1)

LLVM_BIN  = $(shell grep '^LLVM_TOOLS_BINARY_DIR:' $(BUILD_DIR)/CMakeCache.txt 2>/dev/null | cut -d= -f2)
CLANG     = $(if $(LLVM_BIN),$(LLVM_BIN)/clang,clang)

SDL2_CFLAGS := $(shell pkg-config --cflags sdl2 2>/dev/null)
SDL2_LIBS   := $(shell pkg-config --libs sdl2 2>/dev/null || echo "-L/opt/homebrew/lib -lSDL2")

.PHONY: all build compile run clean

all: build

$(BUILD_DIR)/CMakeCache.txt:
	cmake -B $(BUILD_DIR) -DCMAKE_BUILD_TYPE=Release

build: $(BUILD_DIR)/CMakeCache.txt
	cmake --build $(BUILD_DIR)

compile: build
	$(SKIBC) "$(SRC_ABS)"
	$(CLANG) -O2 -Wno-override-module "$(LL_OUT)" "$(SIM_LIB)" -Isim $(SDL2_CFLAGS) $(SDL2_LIBS) -o "$(EXE_OUT)"

clean:
	rm -rf $(BUILD_DIR)
