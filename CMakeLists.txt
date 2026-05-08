cmake_minimum_required(VERSION 3.16)

project(deskCardProject VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_AUTORCC ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)
find_package(Qt6 REQUIRED COMPONENTS Core)
find_package(Qt6 REQUIRED COMPONENTS pdf)

qt_standard_project_setup(REQUIRES 6.8)

qt_add_executable(deskCard
    main.cpp
)

qt_add_qml_module(deskCard
    URI deskCard
    VERSION 1.0
    QML_FILES
        Main.qml
        OperateArea.qml
        PreviewArea.qml
        SplashWindow.qml
        SOURCES fontsettingstablemodel.h fontsettingstablemodel.cpp
        SOURCES wordslistmodel.h wordslistmodel.cpp
        SOURCES generatetypstfile.h generatetypstfile.cpp
        SOURCES filemanager.h filemanager.cpp
        RESOURCES resource.qrc
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(deskCard PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.deskCard
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(deskCard
    PRIVATE Qt6::Quick
)
target_link_libraries(deskCard PRIVATE Qt6::Core)
target_link_libraries(deskCard PRIVATE Qt6::Pdf)

include(GNUInstallDirs)
install(TARGETS deskCard
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
