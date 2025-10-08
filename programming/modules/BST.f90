MODULE C_BST
  !A Binary search tree class

  USE list_types
  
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
      PROCEDURE :: rebalance_tree
  END TYPE BST


  CONTAINS



  SUBROUTINE add_item(self, payload)
    !A subroutine to add a tree_node to the tree.
    !The general rule to remember is that: If the 
    !key is equal to the node overwrite the value.
    !If less, go to left, if greater, go to right.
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
  !A support function to locate_item() member procedure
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
    INTEGER::index

    index = 1
    !call the recursive extraction function
    CALL extractor(self%root, arr, index)


  END SUBROUTINE extract_data

  RECURSIVE SUBROUTINE extractor(a_node, arr, i)
    !A support function to extract_data() member procedure

    TYPE(tree_node), POINTER :: a_node 
    TYPE(pair), INTENT(INOUT) :: arr(:)
    INTEGER, INTENT(INOUT) :: i
    INTEGER :: sizearr

    sizearr = SIZE(arr)

    !check if the node is null 
    IF(.NOT. ASSOCIATED(a_node)) RETURN
    
    !Extract data from the left subtree
    CALL extractor(a_node%left, arr, i)

    !Print the data
    !PRINT *, a_node%data

    !store to array 
    !if (i<=sizearr) then
    arr(i) = a_node%data
    !end if
   
    i = i + 1
    
    !Extract data from the right subtree
    CALL extractor(a_node%right, arr, i)

  END SUBROUTINE extractor

  RECURSIVE FUNCTION depth_tree(current_node) RESULT(depth)
    !A recursive function that returns the depth of the tree.
    !The depth of a tree is the number of  edges on the longest 
    !path from the root node to a leaf node. For a single-node
    !tree,the depth is 0. 
  
    !a tree_node pointer for traversing the tree
    TYPE(tree_node), POINTER :: current_node
    !counter
    INTEGER :: depth

    !Base case:
    IF (.NOT. ASSOCIATED(current_node)) THEN
      depth = 0 
    ELSE
      !make a recursive call
      depth = 1 + MAX(depth_tree(current_node%right), depth_tree(current_node%left)) 

    END IF
  END FUNCTION depth_tree

  RECURSIVE FUNCTION n_single_leaf_nodes(current_node) RESULT(count)
    !a tree_node pointer for traversing the tree
    TYPE(tree_node), POINTER :: current_node
    !counter
    INTEGER :: count

    ! Base case: If the node is NULL, return 0
    IF (.NOT. ASSOCIATED(current_node)) THEN
        count = 0
        RETURN
    END IF

    ! Initialize count to 0
    count = 0

    ! Check if the current node has only one child
    IF (ASSOCIATED(current_node%left) .NEQV. ASSOCIATED(current_node%right)) THEN
        count = 1
    END IF

    ! Recursively count in left and right subtrees
    count = count + n_single_leaf_nodes(current_node%left)
    count = count + n_single_leaf_nodes(current_node%right)

  END FUNCTION n_single_leaf_nodes

  SUBROUTINE rebalance_tree(self)
    !A subroutine to rebalance the BST.
    !This means to redistribute the data
    !more evenly in the tree so that 
    !lookup of elements take the least
    !amount of time. This means tree is shallow
    !and less nodes with single leaf connected.

    CLASS(BST), INTENT(INOUT) :: self

    !to store the size of the tree
    INTEGER :: n_nodes 

    !to store the sorted tree nodes
    TYPE(pair), ALLOCATABLE :: sorted_array(:)

    !get size of the tree and extract the data in order
    n_nodes = self%size_tree()

    !allocate the array that will contain the data of the tree nodes
    ALLOCATE(sorted_array(n_nodes))

    !extract the data
    CALL self%extract_data(sorted_array)
    
    !discard the old tree.Deallocate
    CALL self%free_tree()

    self%root => NULL()
    
    !Rebuild the tree
    CALL build_balanced_tree(self%root, sorted_array, 1, n_nodes)

    !deallocate the sorted array
    DEALLOCATE(sorted_array)

  END SUBROUTINE rebalance_tree

  RECURSIVE SUBROUTINE build_balanced_tree(current_node, array, start, end)
    !a recursive helper subroutine to rebalanc_tree
    !that redistributes the data stored in the array containing 
    !the sorted data by key back into the tree. 
  
    TYPE(tree_node), POINTER :: current_node
    !the array to contain the sorted tree nodes
    TYPE(pair), DIMENSION(:), INTENT(IN) :: array

    !the indices of the first and last element of the current array
    INTEGER, INTENT(IN) :: start, end

    !the index of the mid element 
    INTEGER :: mid

    !stopping condition: no more elements
    IF (start .GT. end) THEN
      current_node => NULL()
      RETURN
    END IF

    mid = (start + end) / 2
    !allocate the node
    ALLOCATE(current_node)
    !select the mid element of the array as root
    current_node%data = array(mid)
    !fill the left subtree recursively
    CALL build_balanced_tree(current_node%left, array, start, mid - 1)
    !fill the right subtree recursively
    CALL build_balanced_tree(current_node%right, array, mid + 1, end)

END SUBROUTINE build_balanced_tree

END MODULE C_BST