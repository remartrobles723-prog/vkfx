set(RESHADE_SRC
    effect_codegen_spirv.cpp
    effect_expression.cpp
    effect_lexer.cpp
    effect_parser.cpp
    effect_preprocessor.cpp
    effect_symbol_table.cpp
)

add_library(reshade STATIC ${RESHADE_SRC})

set_property(TARGET reshade PROPERTY POSITION_INDEPENDENT_CODE ON)

target_include_directories(reshade PUBLIC ${CMAKE_CURRENT_SOURCE_DIR})

target_link_libraries(reshade INTERFACE SPIRV-Headers::SPIRV-Headers)

target_compile_options(reshade PRIVATE -Wno-unknown-pragmas)
