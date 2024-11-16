PROGRAM test
  USE llist

  IMPLICIT NONE

  TYPE(a_llist),POINTER :: my_llist
  TYPE(pair) :: first, second, find, third, fourth

  TYPE(node), POINTER :: a_node => NULL()

  first%value = 3.14
  first%key = 1

  second%value = 7.5
  second%key=11


  third%value = 8099.7
  third%key=11

  fourth%value =5678.0
  fourth%key=13

  ALLOCATE(my_llist)

  CALL my_llist%push_front(first)
  CALL my_llist%push_front(second)

  !print the values in the data
  !ALLOCATE(a_node)
  !a_node => my_llist%head
  !PRINT*, my_llist%head%data%value
  !my_llist%head => my_llist%head%next
  !PRINT*, my_llist%head%data%value
  !my_llist%head => my_llist%head%next
  !PRINT*, my_llist%head%data%value

  !DO WHILE (ASSOCIATED(a_node))
    !PRINT*, my_llist%head%data%value
    !PRINT*, a_node%data%value
    !my_llist%head => my_llist%head%next
    !a_node=>a_node%next
  !END DO

  !find = my_llist%search(12)
  PRINT *, 'Before overwrite'

  PRINT *,my_llist%search(11)

  CALL my_llist%overwrite(third)

  PRINT *, 'After overwrite'

  PRINT *,my_llist%search(11)
 
  PRINT *, "Add a new node with a new data using overwrite"

  CAll my_llist%overwrite(fourth)

  PRINT *,my_llist%search(13)

  CALL my_llist%delete_list()

  PRINT *,my_llist%search(156)

  DEALLOCATE(my_llist)


END PROGRAM test