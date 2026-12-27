function(pans_enable_warnings target)
    if (CMAKE_CXX_COMPILER_ID MATCHES "Clang|GNU")
        target_compile_options(
            ${target}
            PRIVATE
                -Wall
                -Wextra
                -Wpedantic
                -Wshadow
                -Wnon-virtual-dtor
        )
    elseif (MSVC)
        target_compile_options(${target} PRIVATE /W4 /permissive-)
    endif ()
endfunction()
