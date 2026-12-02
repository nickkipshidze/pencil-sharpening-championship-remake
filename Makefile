CXX = g++
CXXFLAGS = -Wall -Wextra -std=c++23 -I./include/
LDLIBS = -lSDL3 -lSDL3_image -lSDL3_ttf

TARGET = main
SRC = $(wildcard ./src/*.cpp)

$(TARGET): $(SRC)
	$(CXX) $(CXXFLAGS) $(SRC) -o ./build/$(TARGET) $(LDLIBS)

run: $(TARGET)
	mkdir -p ./build/
	./build/$(TARGET)

clean:
	rm ./build/*

.PHONY: run clean
