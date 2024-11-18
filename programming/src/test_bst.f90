PROGRAM test_bst
  !a driver program for testing C_BST

  USE C_BST

  IMPLICIT NONE

  TYPE(BST), POINTER :: my_bst
  TYPE(pair) :: first, second, third, fourth
  REAL :: test_value
  INTEGER :: test_key

  TYPE(pair), ALLOCATABLE, DIMENSION(:) :: arr

  !the payload of the would-be root
  first%value=3.14
  first%key=11
    
  second%value = 2.17
  second%key=13

  third%value = 8.30
  third%key=7
  

  !a payload with same key as root
  fourth%value = 11.256
  fourth%key = 11

  fourth%value = 90.45
  fourth%key = 45

  ALLOCATE(my_bst)

  CALL my_bst%add_item(first)
  CALL my_bst%add_item(second)
  CALL my_bst%add_item(third)
  PRINT*, "The root contains the payload: ", my_bst%root%data
  CALL my_bst%add_item(fourth)
  PRINT*, "The root now contains the payload: ", my_bst%root%data

  PRINT *, "The number of nodes in the tree at this point is : ", my_bst%count

  ALLOCATE(arr(my_bst%count))

  !PRINT *, "The elements are "

  CALL my_bst%extract_data(arr)

  PRINT *, arr

  PRINT *, "Test tree lookup:"

  test_key = 11

  test_value = my_bst%locate_item(test_key)

  PRINT *, "Do a look up. The value corresponding to key= ", test_key, " is ", test_value

  test_key = 13

  test_value = my_bst%locate_item(test_key)

  PRINT *, "Do a look up. The value corresponding to key= ", test_key, " is ", test_value

  test_key = 7

  test_value = my_bst%locate_item(test_key)

  PRINT *, "Do a look up. The value corresponding to key= ", test_key, " is ", test_value


  PRINT *, "Test a key that is not in the tree :"
  test_key = 18

  test_value = my_bst%locate_item(test_key)

  PRINT *, "Do a look up. The value corresponding to key= ", test_key, " is ", test_value

  CALL my_bst%free_tree()

  DEALLOCATE(my_bst)

  DEALLOCATE(arr)


END PROGRAM test_bst