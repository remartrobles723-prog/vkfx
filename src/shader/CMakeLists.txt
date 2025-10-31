find_program(GLSLANG_VALIDATOR glslangValidator)

if(NOT GLSLANG_VALIDATOR)
    message(FATAL_ERROR "glslangValidator not found! Please install it.")
endif()

set(SHADER_SRC
    cas.frag.glsl
    deband.frag.glsl
    dls.frag.glsl
    full_screen_triangle.vert.glsl
    fxaa.frag.glsl
    lut.frag.glsl
    smaa_blend.frag.glsl
    smaa_blend.vert.glsl
    smaa_edge_color.frag.glsl
    smaa_edge_luma.frag.glsl
    smaa_edge.vert.glsl
    smaa_neighbor.frag.glsl
    smaa_neighbor.vert.glsl
)

set(SHADER_FILES "")

foreach(shader_file ${SHADER_SRC})
    string(REPLACE ".glsl" "" output_header_name ${shader_file})
    set(output_header "${CMAKE_CURRENT_BINARY_DIR}/${output_header_name}.h")
    add_custom_command(
        OUTPUT ${output_header}
        COMMAND ${GLSLANG_VALIDATOR} -V -x -o ${output_header} ${CMAKE_CURRENT_SOURCE_DIR}/${shader_file}
        DEPENDS ${CMAKE_CURRENT_SOURCE_DIR}/${shader_file}
    )
    list(APPEND SHADER_FILES ${output_header})
endforeach()

set(SHADER_FILES ${SHADER_FILES} PARENT_SCOPE)

add_custom_target(shaders DEPENDS ${SHADER_FILES})
