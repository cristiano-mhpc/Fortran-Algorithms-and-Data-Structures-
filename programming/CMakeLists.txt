# CMake build for P1.6 code tree
cmake_minimum_required(VERSION 3.16)
project(project VERSION 1.0 LANGUAGES Fortran C)
set(CMAKE_BUILD_TYPE RelWithDebInfo)

add_executable(00_hello src/00_hello.f90)
#add_executable(01_readint src/01_readint.f90)
#add_executable(02_readfloat src/02_readfloat.f90)
#add_executable(03_issort src/03_issort.f90)
#add_executable(04_issort src/04_issort.f90 modules/list_tools.f90)
#add_executable(05_issort src/05_issort.f90 modules/list_tools.f90)
#add_executable(06_issort src/06_issort.f90 modules/list_tools.f90)
#add_executable(07_derived src/07_derived.f90 modules/list_tools.f90)
#add_executable(08_pairsort src/08_pairsort.f90 modules/list_types.f90 modules/list_tools.f90)


#add_executable(09_simplesort src/09_simplesort.f90 modules/list_types.f90 modules/list_tools.f90 modules/sorting.f90 )
#add_executable(10_bublesort src/10_bubblesort.f90 modules/list_types.f90 modules/list_tools.f90 modules/sorting.f90 )
#add_executable(11_insertionsort src/11_insertionsort.f90 modules/list_types.f90 modules/list_tools.f90 modules/sorting.f90)
#add_executable(13_mergesort src/13_mergesort.f90 modules/list_types.f90 modules/list_tools.f90 modules/sorting.f90)
#add_executable(14_hybridsort src/14_hybridsort.f90 modules/list_types.f90 modules/list_tools.f90 modules/sorting.f90)

#add_executable(testing src/test.f90 modules/list_types.f90 modules/list_tools.f90 modules/llist.f90)

add_library(inthash_c src/inthash.c)
add_executable(16_lookup src/16_array_lookup.f90 modules/list_types.f90 modules/list_tools.f90 modules/llist.f90 modules/hash_table.f90 modules/hashfunc.f90 modules/BST.f90)
target_link_libraries(16_lookup PRIVATE inthash_c)

#add_library(sortmod.9 SHARED modules/list_types.f90 modules/list_tools.f90 modules/sorting.f90 )
#add_executable(09_simplesort $<TARGET_OBJECTS:sortmod.9> src/09_simplesort.f90)
#add_executable(18_stack_arr src/18_stack_arr.f90 modules/stack_arr.f90)
#add_executable(19_stack_llist src/19_stack_llist.f90 modules/stack_llist.f90)

#add_executable(test_bst src/test_bst.f90 modules/list_types.f90 modules/BST.f90)

enable_testing()

add_test(NAME Hello
  COMMAND sh -c "exec $<TARGET_FILE:00_hello> < ${PROJECT_SOURCE_DIR}/data/d1_2.dat")
set_tests_properties(Hello
        PROPERTIES PASS_REGULAR_EXPRESSION "Hello, World!")
