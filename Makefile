CXX := g++
CXXFLAGS := -std=c++17 -O2 -Wall -Wextra -pedantic
AR := ar
ARFLAGS := rcs

APP := start
LIB := libcalc.a

.PHONY: all clean

all: $(APP)

calculator.o: calculator.cpp calculator.h
	$(CXX) $(CXXFLAGS) -c calculator.cpp -o calculator.o

$(LIB): calculator.o
	$(AR) $(ARFLAGS) $(LIB) calculator.o

$(APP): main.cpp $(LIB)
	$(CXX) $(CXXFLAGS) main.cpp $(LIB) -o $(APP)

clean:
	rm -f *.o $(LIB) $(APP)
