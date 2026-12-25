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
    src/presentation/model/waveformmodel.h
    src/presentation/model/waveformmodel.cpp
)

target_compile_features(appDraft PRIVATE cxx_std_17)
target_include_directories(appDraft PRIVATE src src/presentation/model src/presentation/viewmodel)

set_source_files_properties(
    src/presentation/view/style/Theme.qml
    PROPERTIES QT_QML_SINGLETON_TYPE TRUE
)

set(draft_qml_files
    src/presentation/view/Main.qml
    src/presentation/view/style/Theme.qml
    src/presentation/view/component/CustomButton.qml
    src/presentation/view/component/CustomComboBox.qml
    src/presentation/view/component/CustomFieldBackground.qml
    src/presentation/view/component/CustomMenu.qml
    src/presentation/view/component/CustomMenuBar.qml
    src/presentation/view/component/CustomMenuItem.qml
    src/presentation/view/component/CustomPanel.qml
    src/presentation/view/component/CustomPlotPanel.qml
    src/presentation/view/component/CustomSwitch.qml
    src/presentation/view/component/CustomTextField.qml
    src/presentation/view/page/ChannelMonitorPanel.qml
    src/presentation/view/page/ConnectionPanel.qml
    src/presentation/view/page/WaveformPage.qml
    src/presentation/view/page/WaveformConfigPanel.qml
    src/presentation/view/page/WaveformDisplayPanel.qml
)

# Keep QML types in the module root so they share the implicit import on Qt 6.5+.
foreach(qml_file IN LISTS draft_qml_files)
    get_filename_component(qml_name "${qml_file}" NAME)
    set_source_files_properties("${qml_file}" PROPERTIES QT_RESOURCE_ALIAS "${qml_name}")
endforeach()

qt_add_qml_module(appDraft
    URI Draft
    SOURCES
        src/presentation/viewmodel/waveformviewmodel.h
        src/presentation/viewmodel/waveformviewmodel.cpp
    QML_FILES ${draft_qml_files}
)

qt_add_resources(appDraft "view_assets"
    PREFIX "/"
    BASE "src/presentation/view"
    FILES
        src/presentation/view/asset/logout.svg
        src/presentation/view/asset/sun.svg
        src/presentation/view/asset/moon.svg
        src/presentation/view/asset/plug.svg
        src/presentation/view/asset/bug.svg
        src/presentation/view/asset/rotate-2.svg
        src/presentation/view/asset/player-play.svg
        src/presentation/view/asset/device-floppy.svg
        src/presentation/view/asset/check.svg
        src/presentation/view/asset/chevron-down.svg
        src/presentation/view/asset/LICENSE-tabler.txt
)

target_link_libraries(appDraft
    PRIVATE
        Qt6::Quick
)
