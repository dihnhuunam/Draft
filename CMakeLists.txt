cmake_minimum_required(VERSION 3.19)

project(Draft VERSION 0.1 LANGUAGES CXX)

find_package(Qt6 6.5 REQUIRED
    COMPONENTS
        Quick
)
qt_standard_project_setup(REQUIRES 6.5)

qt_add_executable(appDraft
    src/main.cpp
    src/domain/waveform.h
)

target_compile_features(appDraft PRIVATE cxx_std_17)

qt_add_qml_module(appDraft
    URI Draft
    QML_FILES
        src/presentation/view/Main.qml
)

target_link_libraries(appDraft
    PRIVATE
        Qt6::Quick
)
