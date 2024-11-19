PROGRAM test_bst
  !a driver program for testing 
  !the functionalities of 
  !BST class C_BST
  
  USE C_BST

  IMPLICIT NONE

  TYPE(BST), POINTER :: my_bst
  TYPE(pair) :: first, second, third, fourth, fifth,sixth
  TYPE(pair) :: test_value
  INTEGER :: test_key, n_single_leaf, n_depth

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

  fifth%value = 101.1
  fifth%key = 75

  sixth%value = 1034.1
  sixth%key = 7190

  ALLOCATE(my_bst)

  CALL my_bst%add_item(first)
  CALL my_bst%add_item(second)
  CALL my_bst%add_item(third)
  PRINT*, "The root contains the payload: ", my_bst%root%data
  CALL my_bst%add_item(fourth)
  PRINT*, "The root now contains the payload: ", my_bst%root%data
  CALL my_bst%add_item(fifth)

  CALL my_bst%add_item(sixth)

  PRINT *, "The number of nodes in the tree at this point is : ", my_bst%count
  
  ALLOCATE(arr(my_bst%count))


  !PRINT *, "The elements are "

  CALL my_bst%extract_data(arr)

  PRINT *, arr

  PRINT *, "Test tree lookup:"

  test_key = 11

  test_value = my_bst%locate_item(test_key)

  PRINT *, "Do a look up. The value corresponding to key= ", test_key, " is ", test_value%value

  test_key = 13

  test_value = my_bst%locate_item(test_key)

  PRINT *, "Do a look up. The value corresponding to key= ", test_key, " is ", test_value%value

  test_key = 7

  test_value = my_bst%locate_item(test_key)

  PRINT *, "Do a look up. The value corresponding to key= ", test_key, " is ", test_value%value

  PRINT *, "Test a key that is not in the tree :"
  test_key = 18

  test_value = my_bst%locate_item(test_key)

  PRINT *, "Do a look up. The value corresponding to key= ", test_key, " is ", test_value%value

  n_depth = depth_tree(my_bst%root)

  PRINT *, "The depth of the tree is ", n_depth
  
  n_single_leaf = n_single_leaf_nodes(my_bst%root)
  
  PRINT *, "The number of nodes with single leaf is : ", n_single_leaf

  PRINT *, "We now rebalance the tree."

  CALL my_bst%rebalance_tree()

  n_single_leaf = n_single_leaf_nodes(my_bst%root)
  
  PRINT *, "The number of nodes with single leaf is : ", n_single_leaf

  !CALL my_bst%extract_data(arr)

  !PRINT *, arr

  n_depth = depth_tree(my_bst%root)

  PRINT *, "The depth of the tree is ", n_depth

  CALL my_bst%free_tree()

  DEALLOCATE(my_bst)

  DEALLOCATE(arr)


END PROGRAM test_bst