find_package(Qt6 6.8 REQUIRED COMPONENTS Quick QuickControls2)

qt_standard_project_setup(REQUIRES 6.8)

qt_add_executable(getby_app
    main.cpp
)

target_link_libraries(getby_app PRIVATE
    Qt6::Quick
    Qt6::QuickControls2
    getby_domain
)

set_source_files_properties(theme/Theme.qml PROPERTIES QT_QML_SINGLETON_TYPE TRUE)

file(GLOB QML_ICONS RELATIVE ${CMAKE_CURRENT_SOURCE_DIR} CONFIGURE_DEPENDS icons/*.svg)

qt_add_qml_module(getby_app
    URI GetBy
    VERSION 1.0
    QML_FILES
        Main.qml
        theme/Theme.qml
        components/PaperNote.qml
        components/PixelButton.qml
        components/PixelPanel.qml
        components/PixelPin.qml
        components/Hotspot.qml
        components/QuickBar.qml
        components/SheetHeader.qml
        components/FoodItem.qml
        components/ExpiryChip.qml
        overlays/FridgeOverlay.qml
        overlays/BoardOverlay.qml
        overlays/PlanOverlay.qml
        screens/RoomScreen.qml
        screens/FridgeScreen.qml
        screens/BoardScreen.qml
        screens/PlanScreen.qml
    RESOURCES
        assets/room.png
        assets/kitchen.png
        assets/study.png
        assets/balcony.png
        fonts/ArkPixel.ttf
        fonts/Nunito.ttf
        fonts/IBMPlexMono-Regular.ttf
        fonts/IBMPlexMono-Bold.ttf
        ${QML_ICONS}
)
