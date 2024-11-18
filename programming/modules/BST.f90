MODULE C_BST

  USE list_types
  !A Binary search tree class
  IMPLICIT NONE

  PRIVATE tree_node
  PUBLIC BST

  TYPE tree_node
    TYPE(pair) :: data
    TYPE(tree_node), POINTER :: left => NULL()
    TYPE(tree_node), POINTER :: right => NULL()
  END TYPE tree_node

  TYPE BST
      TYPE(tree_node), POINTER :: root=>NULL()
      !an integer that keeps track of the number of nodes
      INTEGER :: count = 0

    CONTAINS
      PROCEDURE :: add_item
      PROCEDURE :: locate_item
      PROCEDURE :: free_tree
      PROCEDURE :: size_tree
      PROCEDURE :: extract_data
      PROCEDURE :: depth_tree
  END TYPE BST

 
  CONTAINS

  SUBROUTINE add_item(self, payload)
    !add a node to the tree
    CLASS(BST) :: self
    TYPE(pair) :: payload

    !pointer to the new node to be added 
    TYPE(tree_node), POINTER :: new_node=>NULL()
    !a pointer for traversing the tree
    TYPE(tree_node), POINTER :: node_ptr=>NULL()
    TYPE(tree_node), POINTER :: parent_ptr => NULL()

    ALLOCATE(new_node)
   
    !set the fields of new_node
    new_node%right=>NULL()
    new_node%left=>NULL()
    new_node%data=payload

    !check if the root is associated
    IF (.NOT. ASSOCIATED(self%root)) THEN
      !tree is empty
      self%root=>new_node
      self%count = self%count + 1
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
      self%count =self%count+1
    END IF

  END SUBROUTINE add_item


  RECURSIVE FUNCTION locate_item(self, key) RESULT(the_value)
    !a function that returns the value field 
    !of the data in the node corresponding to key
    CLASS(BST), INTENT(IN) :: self
    INTEGER, INTENT(IN) :: key
    TYPE(pair) :: the_value

    !a node pointer for walking through the tree
    TYPE(tree_node), POINTER :: node_ptr => NULL()

    !associate node_ptr to the root
    node_ptr => self%root

    !call the recursive locator function
    the_value = locator(node_ptr, key)

  END FUNCTION locate_item


  RECURSIVE FUNCTION locator(a_root, key) RESULT(the_value)
  !a function that returns the value field 
  !of the data in the node corresponding to key

  TYPE(tree_node), POINTER, INTENT(IN):: a_root
  INTEGER, INTENT(IN) :: key
  TYPE(pair) :: the_value

  !default if not found
  the_value%value = -1.0
  the_value%key = -1
   
  !BASE case: the key is not found
  IF (.NOT. ASSOCIATED(a_root)) RETURN
    
    !BASE case: key matches that of the root
    IF (ASSOCIATED(a_root)) THEN
      IF(a_root%data%key .EQ. key) THEN
      the_value = a_root%data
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

  SUBROUTINE free_tree(self)
    !a procedure to free all the memory allocated by tree
    CLASS(BST), INTENT(INOUT) :: self 

    !call the recursive deallocation function
    CALL release(self%root)

    !set the root to null after deallocation 
    self%root => NULL()
  END SUBROUTINE free_tree


  RECURSIVE SUBROUTINE release(a_node)
  
    TYPE(tree_node), POINTER :: a_node 

    !check if the node is null 
    IF(.NOT. ASSOCIATED(a_node)) RETURN

    !Free the left subtree
    CALL release(a_node%left)

    !Free the right subtree
    CALL release(a_node%right)

    !Deallocate a_node
    DEALLOCATE(a_node)

  END SUBROUTINE release


  INTEGER FUNCTION size_tree(self)
    !A function that returns the number of nodes 
    !in the tree 
    CLASS(BST), INTENT(IN) :: self 

    size_tree = self%count

  END FUNCTION size_tree


  SUBROUTINE extract_data(self, arr)
    CLASS(BST), INTENT(IN) :: self
    !the array to contain the data
    TYPE(pair), INTENT(INOUT) :: arr(:)
    INTEGER::index=1
    !call the recursive extraction function
    CALL extractor(self%root, arr, index)

    !sort the array by_value

  END SUBROUTINE extract_data

  RECURSIVE SUBROUTINE extractor(a_node, arr, i)
    TYPE(tree_node), POINTER :: a_node 
    TYPE(pair), INTENT(INOUT) :: arr(:)
    INTEGER, INTENT(INOUT) :: i

    !check if the node is null 
    IF(.NOT. ASSOCIATED(a_node)) RETURN
    
    !Extract data from the left subtree
    CALL extractor(a_node%left, arr, i)

    !Print the data
    !PRINT *, a_node%data

    !store to array 
    arr(i) = a_node%data
    i = i + 1

    !Extract data from the right subtree
    CALL extractor(a_node%right, arr, i)

  END SUBROUTINE extractor

  INTEGER FUNCTION depth_tree(self)
  !A function that returns the depth of the tree
  CLASS(BST), INTENT(IN) :: self 

  

  END FUNCTION depth_tree




END MODULE C_BST