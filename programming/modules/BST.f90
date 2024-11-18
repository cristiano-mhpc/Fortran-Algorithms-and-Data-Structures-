MODULE C_BST

  !A Binary search tree class
  IMPLICIT NONE

  PUBLIC pair, BST

  !declare a derived type pair
  TYPE pair
      INTEGER :: key
      REAL :: value
    END TYPE pair

  TYPE node
    TYPE(pair) :: data
    TYPE(node), POINTER :: left => NULL()
    TYPE(node), POINTER :: right => NULL()
  END TYPE node

  TYPE BST
      TYPE(node), POINTER :: root=>NULL()
    CONTAINS
      PROCEDURE :: add_item
      PROCEDURE :: locate_item
      PROCEDURE :: free_tree
  END TYPE BST

 
  CONTAINS

  SUBROUTINE add_item(self, payload)
    !add a node to the tree
    CLASS(BST) :: self
    TYPE(pair) :: payload

    !pointer to the new node to be added 
    TYPE(NODE), POINTER :: new_node=>NULL()
    !a pointer for traversing the tree
    TYPE(NODE), POINTER :: node_ptr=>NULL()
    TYPE(node), POINTER :: parent_ptr => NULL()

    ALLOCATE(new_node)
   
    !set the fields of new_node
    new_node%right=>NULL()
    new_node%left=>NULL()
    new_node%data=payload

    !check if the root is associated
    IF (.NOT. ASSOCIATED(self%root)) THEN
      !tree is empty
      self%root=>new_node
      RETURN

    ELSE

      !tree is not empty. Associate node_ptr 
      !with the root
      node_ptr=>self%root

      !traverse the tree to find the right place
      DO WHILE (ASSOCIATED(node_ptr))
        !parent_ptr to track the last node visited 
        parent_ptr => node_ptr
        IF (payload%key > node_ptr%data%key) THEN
          !Go to the right
          node_ptr=>node_ptr%right
        ELSE IF (payload%key < node_ptr%data%key) THEN
          !Go to the left
          node_ptr=>node_ptr%left
        ELSE 
          ! Key already exists: Overwrite value and exit
          node_ptr%data%value=payload%value
          !discard new_node
          DEALLOCATE(new_node)
          RETURN
        END IF
      END DO

      ! Link the new node to the parent
      IF (payload%key > parent_ptr%data%key) THEN
        parent_ptr%right => new_node
      ELSE
        parent_ptr%left => new_node
      END IF

    END IF

  END SUBROUTINE add_item


  RECURSIVE FUNCTION locate_item(self, key) RESULT(the_value)
    !a function that returns the value field 
    !of the data in the node corresponding to key
    CLASS(BST), INTENT(IN) :: self
    INTEGER, INTENT(IN) :: key
    REAL :: the_value

    !a node pointer for walking through the tree
    TYPE(node), POINTER :: node_ptr => NULL()

    !associate node_ptr to the root
    node_ptr => self%root

    !call the recursive locator function
    the_value = locator(node_ptr, key)

  END FUNCTION locate_item


  RECURSIVE FUNCTION locator(a_root, key) RESULT(the_value)
  !a function that returns the value field 
  !of the data in the node corresponding to key

  TYPE(node), POINTER, INTENT(IN):: a_root
  INTEGER, INTENT(IN) :: key
  REAL :: the_value

  !default if not found
  the_value = -1.0
   
  !BASE case: the key is not found
  IF (.NOT. ASSOCIATED(a_root)) RETURN
    
  !BASE case: key matches that of the root
  IF (ASSOCIATED(a_root)) THEN
    IF(a_root%data%key .EQ. key) THEN
      the_value = a_root%data%value
      RETURN
    END IF

    !If key is smaller search the left subtree
    IF(key < a_root%data%key) THEN
        the_value = locator(a_root%left, key)
    ELSE 
    !search the right
    the_value = locator(a_root%right, key)
    END IF

  END IF

END FUNCTION locator


END MODULE C_BST