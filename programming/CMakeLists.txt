# CMake build for P1.6 code tree
cmake_minimum_required(VERSION 3.16)
project(project VERSION 1.0 LANGUAGES Fortran C)
set(CMAKE_BUILD_TYPE RelWithDebInfo)

add_executable(00_hello src/00_hello.f90)
add_executable(01_readint src/01_readint.f90)
add_executable(02_readfloat src/02_readfloat.f90)
add_executable(03_issort src/03_issort.f90)
add_executable(04_issort src/04_issort.f90 modules/list_tools.f90)
add_executable(05_issort src/05_issort.f90 modules/list_tools.f90)
add_executable(06_issort src/06_issort.f90 modules/list_tools.f90)
add_executable(07_derived src/07_derived.f90 modules/list_tools.f90)

add_executable(08_pairsort src/08_pairsort.f90 modules/list_types.f90 modules/list_tools.f90)
add_executable(09_simplesort src/09_simplesort.f90 modules/list_types.f90 modules/list_tools.f90 modules/sorting.f90 )
add_executable(10_bubblesort src/10_bubblesort.f90 modules/list_types.f90 modules/list_tools.f90 modules/sorting.f90 )
add_executable(11_insertionsort src/11_insertionsort.f90 modules/list_types.f90 modules/list_tools.f90 modules/sorting.f90)
add_executable(12_quicksort src/12_quicksort.f90 modules/list_types.f90 modules/list_tools.f90 modules/sorting.f90)
add_executable(13_mergesort src/13_mergesort.f90 modules/list_types.f90 modules/list_tools.f90 modules/sorting.f90)
add_executable(14_hybridsort src/14_hybridsort.f90 modules/list_types.f90 modules/list_tools.f90 modules/sorting.f90)

#add_executable(testing src/test.f90 modules/list_types.f90 modules/list_tools.f90 modules/llist.f90)

add_library(inthash_c src/inthash.c)
add_executable(16_lookup src/16_array_lookup.f90 modules/list_types.f90 modules/list_tools.f90 modules/llist.f90 modules/hash_table.f90 modules/hashfunc.f90 modules/BST.f90)
target_link_libraries(16_lookup PRIVATE inthash_c)

#add_library(sortmod.9 SHARED modules/list_types.f90 modules/list_tools.f90 modules/sorting.f90 )
#add_executable(09_simplesort $<TARGET_OBJECTS:sortmod.9> src/09_simplesort.f90)

#for testing the functionalities of the stack array
add_executable(18_stack_arr src/18_stack_arr.f90 modules/stack_arr.f90)
#for testing the functionalities of the stack linked list
add_executable(19_stack_llist src/19_stack_llist.f90 modules/stack_llist.f90)
#for testing the functionalities of the BST
add_executable(test_bst src/test_bst.f90 modules/list_types.f90 modules/BST.f90)


enable_testing()

add_test(NAME Hello
  COMMAND sh -c "exec $<TARGET_FILE:00_hello> < ${PROJECT_SOURCE_DIR}/data/d1_2.dat")
set_tests_properties(Hello
        PROPERTIES PASS_REGULAR_EXPRESSION "Hello, World!")

add_test(NAME test_01
    COMMAND sh -c "exec $<TARGET_FILE:01_readint> < ${PROJECT_SOURCE_DIR}/data/d1_2.dat")
set_tests_properties(test_01
          PROPERTIES PASS_REGULAR_EXPRESSION "The sum matches the checksum.")

add_test(NAME test_02
      COMMAND sh -c "exec $<TARGET_FILE:02_readfloat> < ${PROJECT_SOURCE_DIR}/data/d1_2.dat")
set_tests_properties(test_02
            PROPERTIES PASS_REGULAR_EXPRESSION "The sum matches the checksum.")             

add_test(NAME test_03
      COMMAND sh -c "exec $<TARGET_FILE:03_issort> < ${PROJECT_SOURCE_DIR}/data/d1_2.dat")
set_tests_properties(test_03
              PROPERTIES PASS_REGULAR_EXPRESSION "The array is sorted in ascending manner.") 

add_test(NAME test_04
        COMMAND sh -c "exec $<TARGET_FILE:04_issort> < ${PROJECT_SOURCE_DIR}/data/d2_2.dat")
set_tests_properties(test_04
              PROPERTIES PASS_REGULAR_EXPRESSION "The array is sorted in ascending manner.") 

add_test(NAME test_05
        COMMAND sh -c "exec $<TARGET_FILE:05_issort> < ${PROJECT_SOURCE_DIR}/data/d2_2.dat")
set_tests_properties(test_05
               PROPERTIES PASS_REGULAR_EXPRESSION "The array is sorted in ascending manner.") 

add_test(NAME test_06
          COMMAND sh -c "exec $<TARGET_FILE:06_issort> < ${PROJECT_SOURCE_DIR}/data/d1_2.dat")
set_tests_properties(test_06
            PROPERTIES PASS_REGULAR_EXPRESSION "The array is sorted in ascending manner.") 

add_test(NAME test_07
            COMMAND sh -c "exec $<TARGET_FILE:07_derived> < ${PROJECT_SOURCE_DIR}/data/d3_2.dat")
set_tests_properties(test_07
              PROPERTIES PASS_REGULAR_EXPRESSION "The sum matches the checksum.") 

add_test(NAME test_08
              COMMAND sh -c "exec $<TARGET_FILE:08_pairsort> < ${PROJECT_SOURCE_DIR}/data/d3_2.dat")
set_tests_properties(test_08
                PROPERTIES PASS_REGULAR_EXPRESSION "The array of pairs is ascending by value.") 

add_test(NAME test_08_a
              COMMAND sh -c "exec $<TARGET_FILE:08_pairsort> < ${PROJECT_SOURCE_DIR}/data/d3_2.dat")
set_tests_properties(test_08_a
                  PROPERTIES PASS_REGULAR_EXPRESSION "The array of pairs is NOT descending by key.") 

#unit test for simplesort
add_test(NAME test_09
               COMMAND sh -c "exec $<TARGET_FILE:09_simplesort> < ${PROJECT_SOURCE_DIR}/data/d2_2.dat")
set_tests_properties(test_09
                      PROPERTIES PASS_REGULAR_EXPRESSION "The data is sorted") 

#unit test for bubblesort
add_test(NAME test_10
               COMMAND sh -c "exec $<TARGET_FILE:10_bubblesort> < ${PROJECT_SOURCE_DIR}/data/d2_2.dat")
set_tests_properties(test_10
                      PROPERTIES PASS_REGULAR_EXPRESSION "The data is sorted")

#unit test for insertionsort
add_test(NAME test_11
               COMMAND sh -c "exec $<TARGET_FILE:11_insertionsort> < ${PROJECT_SOURCE_DIR}/data/d2_2.dat")
set_tests_properties(test_11
                PROPERTIES PASS_REGULAR_EXPRESSION "The data is sorted")

#unit test for quicksort 
add_test(NAME test_12
               COMMAND sh -c "exec $<TARGET_FILE:12_quicksort> < ${PROJECT_SOURCE_DIR}/data/d2_2.dat")
set_tests_properties(test_12
                PROPERTIES PASS_REGULAR_EXPRESSION "The data is sorted")

#unit test for mergesort on d2_1.dat
add_test(NAME test_13
               COMMAND sh -c "exec $<TARGET_FILE:13_mergesort> < ${PROJECT_SOURCE_DIR}/data/d2_1.dat")
set_tests_properties(test_13
                PROPERTIES PASS_REGULAR_EXPRESSION "The data is sorted")                

#unit test for mergesort on d2_2.dat
add_test(NAME test_13_a
               COMMAND sh -c "exec $<TARGET_FILE:13_mergesort> < ${PROJECT_SOURCE_DIR}/data/d2_2.dat")
set_tests_properties(test_13_a
                PROPERTIES PASS_REGULAR_EXPRESSION "The data is sorted")

#unit test for mergesort on d2_3.dat
add_test(NAME test_13_b
               COMMAND sh -c "exec $<TARGET_FILE:13_mergesort> < ${PROJECT_SOURCE_DIR}/data/d2_3.dat")
set_tests_properties(test_13_b
                PROPERTIES PASS_REGULAR_EXPRESSION "The data is sorted")

#unit test for mergesort on d2_4.dat
add_test(NAME test_13_c
               COMMAND sh -c "exec $<TARGET_FILE:13_mergesort> < ${PROJECT_SOURCE_DIR}/data/d2_4.dat")
set_tests_properties(test_13_c
                PROPERTIES PASS_REGULAR_EXPRESSION "The data is sorted")

#unit test for mergesort on d2_5.dat
add_test(NAME test_13_d
               COMMAND sh -c "exec $<TARGET_FILE:13_mergesort> < ${PROJECT_SOURCE_DIR}/data/d2_5.dat")
set_tests_properties(test_13_d
                PROPERTIES PASS_REGULAR_EXPRESSION "The data is sorted")

#unit test for mergesort on d2_6.dat
add_test(NAME test_13_e
               COMMAND sh -c "exec $<TARGET_FILE:13_mergesort> < ${PROJECT_SOURCE_DIR}/data/d2_6.dat")
set_tests_properties(test_13_e
                PROPERTIES PASS_REGULAR_EXPRESSION "The data is sorted")

#unit test for hybridsort 
add_test(NAME test_14a
               COMMAND sh -c "exec $<TARGET_FILE:14_hybridsort> < ${PROJECT_SOURCE_DIR}/data/d2_1.dat")
set_tests_properties(test_14a
                PROPERTIES PASS_REGULAR_EXPRESSION "The data is sorted")

add_test(NAME test_14b
               COMMAND sh -c "exec $<TARGET_FILE:14_hybridsort> < ${PROJECT_SOURCE_DIR}/data/d2_2.dat")
set_tests_properties(test_14b
                PROPERTIES PASS_REGULAR_EXPRESSION "The data is sorted")

add_test(NAME test_14c
               COMMAND sh -c "exec $<TARGET_FILE:14_hybridsort> < ${PROJECT_SOURCE_DIR}/data/d2_3.dat")
set_tests_properties(test_14c
                PROPERTIES PASS_REGULAR_EXPRESSION "The data is sorted")

add_test(NAME test_14d
                COMMAND sh -c "exec $<TARGET_FILE:14_hybridsort> < ${PROJECT_SOURCE_DIR}/data/d2_4.dat")
 set_tests_properties(test_14d
                 PROPERTIES PASS_REGULAR_EXPRESSION "The data is sorted")                

add_test(NAME test_14e
                 COMMAND sh -c "exec $<TARGET_FILE:14_hybridsort> < ${PROJECT_SOURCE_DIR}/data/d2_5.dat")
set_tests_properties(test_14e
                  PROPERTIES PASS_REGULAR_EXPRESSION "The data is sorted")   

add_test(NAME test_14f
                  COMMAND sh -c "exec $<TARGET_FILE:14_hybridsort> < ${PROJECT_SOURCE_DIR}/data/d2_6.dat")
 set_tests_properties(test_14f
                   PROPERTIES PASS_REGULAR_EXPRESSION "The data is sorted")   

#unit test if all data structures give consistent checksums on d3_1.dat
add_test(NAME test_16
               COMMAND sh -c "exec $<TARGET_FILE:16_lookup> < ${PROJECT_SOURCE_DIR}/data/d3_1.dat")
set_tests_properties(test_16
                PROPERTIES PASS_REGULAR_EXPRESSION "All Checksums match!")

#unit test if all data structures give consistent checksums on d3_2.dat
add_test(NAME test_16_a
               COMMAND sh -c "exec $<TARGET_FILE:16_lookup> < ${PROJECT_SOURCE_DIR}/data/d3_2.dat")
set_tests_properties(test_16_a
                PROPERTIES PASS_REGULAR_EXPRESSION "All Checksums match!")

#unit test if all data structures give consistent checksums on d3_3.dat
add_test(NAME test_16_b
               COMMAND sh -c "exec $<TARGET_FILE:16_lookup> < ${PROJECT_SOURCE_DIR}/data/d3_3.dat")
set_tests_properties(test_16_b
                PROPERTIES PASS_REGULAR_EXPRESSION "All Checksums match!")

#unit test if all data structures give consistent checksums on d3_4.dat
add_test(NAME test_16_c
               COMMAND sh -c "exec $<TARGET_FILE:16_lookup> < ${PROJECT_SOURCE_DIR}/data/d3_4.dat")
set_tests_properties(test_16_c
                PROPERTIES PASS_REGULAR_EXPRESSION "All Checksums match!")

#unit test if all data structures give consistent checksums on d3_5.dat
add_test(NAME test_16_d
               COMMAND sh -c "exec $<TARGET_FILE:16_lookup> < ${PROJECT_SOURCE_DIR}/data/d3_5.dat")
set_tests_properties(test_16_d
                PROPERTIES PASS_REGULAR_EXPRESSION "All Checksums match!")

#unit test if all data structures give consistent checksums on d3_6.dat
add_test(NAME test_16_e
               COMMAND sh -c "exec $<TARGET_FILE:16_lookup> < ${PROJECT_SOURCE_DIR}/data/d3_6.dat")
set_tests_properties(test_16_e
                PROPERTIES PASS_REGULAR_EXPRESSION "All Checksums match!")