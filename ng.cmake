# EnhancedCombatAI.dll on alandtse's CommonLibSSE-NG (Skyrim 1.6.1170 and 1.7.x, SE and AE); included by E:/WorkSpace/ng-build/CMakeLists.txt (see ng_plugin there).
# The repository's own xmake.lua is the author's build (CommonLibSSE-NG through COMMONLIBSSE_NG_DIR).
file(GLOB _eca_sources RELATIVE "${CMAKE_CURRENT_LIST_DIR}" CONFIGURE_DEPENDS "${CMAKE_CURRENT_LIST_DIR}/src/*.cpp")
find_path(ECA_SIMPLEINI_INCLUDE_DIRS "SimpleIni.h")
ng_plugin(TARGET EnhancedCombatAI_ng NAME EnhancedCombatAI VERSION 1.9.0.0 AUTHOR "tavvfiq" ROOT "${CMAKE_CURRENT_LIST_DIR}"
    SOURCES ${_eca_sources}
    INCLUDES "${CMAKE_CURRENT_LIST_DIR}/include" "${CMAKE_CURRENT_LIST_DIR}/extern/styyx-util/include" "${ECA_SIMPLEINI_INCLUDE_DIRS}"
    PCH "${CMAKE_CURRENT_LIST_DIR}/include/pch.h")
