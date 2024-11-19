MODULE llist
  USE list_types
  IMPLICIT NONE
  PUBLIC a_llist

  TYPE a_llist
    TYPE(node), POINTER :: head=>NULL()

  CONTAINS
    PROCEDURE :: push_front
    PROCEDURE :: overwrite
    PROCEDURE :: search
    PROCEDURE :: delete_list
    
  END TYPE a_llist


  CONTAINS
  
  SUBROUTINE push_front(self, payload)
    !add a node to the front of the list
    CLASS(a_llist) :: self
    TYPE(pair) :: payload

    !pointer to the new node to be added 
    TYPE(node), POINTER :: new_node=>NULL()

    ALLOCATE(new_node)
    
    new_node%next=>NULL()
    new_node%data=payload

    !check if the head is associated
    IF (.NOT. ASSOCIATED(self%head)) THEN
        !list is empty 
        self%head=>new_node
    ELSE 
        !the list is not empty. Set the head to point
        !to the new node
        new_node%next=>self%head
        self%head=>new_node
    END IF

  END SUBROUTINE push_front


  SUBROUTINE overwrite(self, payload)
    ! If a linked list has node with a data whose key
    ! coincide with payload%key, this function 
    ! will overwrite the existing value of that data
    ! with payload%value. Relevant when llist is 
    ! used as a bucket in hashtable.

    CLASS(a_llist) :: self
    TYPE(pair), INTENT(IN) :: payload
    TYPE(node), POINTER :: temp_ptr=>NULL()

    !traverse the linked list
    temp_ptr => self%head
    DO WHILE (ASSOCIATED(temp_ptr) .AND. temp_ptr%data%key .NE. payload%key)
      temp_ptr=>temp_ptr%next
    END DO
    
    IF (ASSOCIATED(temp_ptr)) THEN
      !a node with the same key is found. Overwrite
      temp_ptr%data%value = payload%value
    ELSE
      !if not found, push the payload to the front
      CALL self%push_front(payload)
      
    END IF

  END SUBROUTINE overwrite

  
  TYPE(pair) FUNCTION search(self, i)
    ! It then returns the data pair in the node that matches the key i

    CLASS(a_llist) :: self
    INTEGER, INTENT(IN) :: i
    TYPE(pair) :: null_pair
    TYPE(node), POINTER :: temp_ptr=>NULL()

    null_pair%value=0.0
    null_pair%key=-1
    search=null_pair

    temp_ptr => self%head
    DO WHILE (ASSOCIATED(temp_ptr) .AND. temp_ptr%data%key .NE. i)
        temp_ptr=>temp_ptr%next
    END DO
    IF (ASSOCIATED(temp_ptr)) THEN
      search = temp_ptr%data
    END IF
    
  END FUNCTION search



  SUBROUTINE delete_list(self)

    CLASS(a_llist) :: self

    TYPE(node), POINTER :: node_ptr=>NULL()

    DO WHILE(ASSOCIATED(self%head))
      node_ptr=>self%head%next
      DEALLOCATE(self%head)
      self%head=>node_ptr
    END DO

  END SUBROUTINE delete_list


END MODULE llist

