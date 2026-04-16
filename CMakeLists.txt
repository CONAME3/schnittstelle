cmake_minimum_required(VERSION 4.0)
project(schnittsttelle VERSION 0.0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Core Quick)

add_library(schnittstelle MODULE
    src/temp.cpp
)

target_link_libraries(schnittstelle PRIVATE
    Qt6::Core
    Qt6::Quick
)

install(TARGETS schnittstelle DESTINATION lib/qt6/qml/Schnittstelle)
