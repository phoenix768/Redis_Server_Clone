# Compiler and Flags
CXX = g++
CXXFLAGS = -Wall -Wextra -pthread -MMD -MP -O2
CPPFLAGS = -I$(INC_DIR)

# Directories
SRC_DIR = src
INC_DIR = include
BUILD_DIR = build
BIN_DIR = bin

# Target binary
TARGET = $(BIN_DIR)/server

# Linker libraries
LDLIBS = -lws2_32

# Find all .cpp files in the src directory
SRCS := $(wildcard $(SRC_DIR)/*.cpp)
OBJS := $(patsubst $(SRC_DIR)/%.cpp, $(BUILD_DIR)/%.o, $(SRCS))
DEPS := $(OBJS:.o=.d)

# Default rule
all: $(TARGET)

# Ensure build and bin directories exist
$(BUILD_DIR) $(BIN_DIR):
	if not exist $@ mkdir $@

# Compile .cpp files into .o object files
$(BUILD_DIR)/%.o: $(SRC_DIR)/%.cpp | $(BUILD_DIR)
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) -c $< -o $@

# Link all object files into the final executable
$(TARGET): $(OBJS) | $(BIN_DIR)
	$(CXX) $(CXXFLAGS) $(OBJS) -o $(TARGET) $(LDLIBS)

# Clean up build and output files
clean:
	rm -rf $(BUILD_DIR) $(BIN_DIR)

# Rebuild from scratch
rebuild: clean all

# Run the executable
run: all
	./$(TARGET)

# Include auto-generated dependency files
-include $(DEPS)