MODULE stack_llist
  IMPLICIT NONE

  PUBLIC stack, node, llist

  !The underlying storage type is a linked list.
  !Declare a node type that contains an integer data
  TYPE node
    INTEGER :: data
    TYPE(node), POINTER :: next => NULL()
  END TYPE node

  !declare the linked list class
  TYPE llist
      TYPE(node), POINTER :: head=>NULL()
    CONTAINS
      PROCEDURE :: push_front
      PROCEDURE :: search
      PROCEDURE :: print_list
      PROCEDURE :: delete_list
  END TYPE llist

  INTERFACE llist
    MODULE PROCEDURE llist_copy
  END INTERFACE llist


  !declare the stack class
  TYPE stack
    !the storage for this stack class is a linked list
    TYPE(llist), POINTER :: a_stack=>NULL()
    INTEGER :: stack_size
    INTEGER :: count
    
  CONTAINS
    PROCEDURE :: free_stack
    PROCEDURE :: push
    PROCEDURE :: pop
    PROCEDURE :: length
  END TYPE stack 

INTERFACE stack
  MODULE PROCEDURE stack_default
  MODULE PROCEDURE stack_copy
END INTERFACE stack

  CONTAINS

  !*************************************************8!
  !       PROCEDURES for llist class

  !copy constructor for linked list class. Relevant
  !later in the copy constructor of the stack class
  TYPE(llist) FUNCTION llist_copy(list_source)
    !a function that returns a deep copy of a linked list
    TYPE(llist) :: list_source
    !a pointer used to traverse the nodes of the list_source
    TYPE(NODE), POINTER :: node_ptr=>NULL()

    !a pointer used to traverse the nodes of the list_copy
    TYPE(NODE), POINTER :: current=>NULL()

    !for allocating a new node
    TYPE(NODE), POINTER :: new_node=>NULL()

    !associate node_ptr with head of the source 
    node_ptr => list_source%head

    !traverse the source list and copy each node 
    !to llist_copy in a push back fashion
    IF (.NOT. ASSOCIATED(node_ptr)) THEN
      !list_source is emptyself%a_stack%head
      llist_copy%head=>NULL()
    ELSE
      !allocate a new node for the head of llist_copy
      ALLOCATE(new_node)
      new_node%data = node_ptr%data
      new_node%next => NULL()
      
      !associate  llist_copy%head to this node
      llist_copy%head => new_node

      !associate current to the new_node
      current => new_node

      !associate node_ptr with the hext node in the list_source
      node_ptr => node_ptr%next
      
      DO WHILE(ASSOCIATED(node_ptr))
        ALLOCATE(new_node)
        new_node%data = node_ptr%data
        new_node%next => NULL()

        !link up as the next of the previous node
        current%next => new_node

        !associate current to this new_node
        current => new_node

        !associate node_ptr with the hext node in the list_source
        node_ptr => node_ptr%next
      END DO
    END IF
  END FUNCTION llist_copy

  SUBROUTINE push_front(self, payload)
    !add a node to the front of the list
    !with a data set to payload
    CLASS(llist) :: self
    INTEGER :: payload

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

  INTEGER FUNCTION search(self, i)
    !It then returns the node with a data that matches i

    CLASS(llist) :: self
    INTEGER, INTENT(IN) :: i
    INTEGER :: null_data=0
    TYPE(node), POINTER :: temp_ptr=>NULL()

    !returns 0 if not found
    search=null_data

    temp_ptr => self%head
    DO WHILE (ASSOCIATED(temp_ptr) .AND. temp_ptr%data .NE. i)
      temp_ptr=>temp_ptr%next
    END DO

    IF (ASSOCIATED(temp_ptr)) THEN
      search = temp_ptr%data
    END IF
  
  END FUNCTION search

  SUBROUTINE print_list(self)
    CLASS(llist) :: self
    !for traversing the link list
    TYPE(node), POINTER :: node_ptr=>NULL()

    node_ptr => self%head

    DO WHILE(ASSOCIATED(node_ptr))
      PRINT*, node_ptr%data
      node_ptr=>node_ptr%next
    END DO
  END SUBROUTINE print_list

  SUBROUTINE delete_list(self)
    CLASS(llist) :: self
    TYPE(node), POINTER :: node_ptr=>NULL()

    !Traverse the list and deallocate nodes
    DO WHILE(ASSOCIATED(self%head))
      node_ptr=>self%head%next
      DEALLOCATE(self%head)
      self%head=>node_ptr
    END DO

  END SUBROUTINE delete_list


  !**************************************!
  !   Procedures for stack class
  
  !the default constructor
  TYPE(stack) FUNCTION stack_default()
    
    !set deault stack size to 100
    stack_default%stack_size=100

    !set count to 0
    stack_default%count=0

    !Allocate memory for linked list storage
    ALLOCATE(stack_default%a_stack)

  END FUNCTION stack_default

  !copy constructor
  TYPE(stack) FUNCTION stack_copy(stack_source)
    TYPE(stack) :: stack_source

    !Cleanup the detination stack if already allocated
    IF (ASSOCIATED(stack_copy%a_stack)) THEN
      CALL stack_copy%free_stack()
    END IF

    !copy the stack size 
    stack_copy%stack_size=stack_source%stack_size
    
    !allocate a link list storage
    ALLOCATE(stack_copy%a_stack)

    !copy the linked list storage of the source 
    !IMPORTANT: use copy constructor for a deep copy
    stack_copy%a_stack = llist(stack_source%a_stack)
    
    !copy the current count of stack source 
    stack_copy%count= stack_source%count

  END FUNCTION stack_copy

  !a destructor
  SUBROUTINE free_stack(self)

    CLASS(stack)::self
    
    !call the destructor for the linked list storage
    CALL self%a_stack%delete_list()

    !deallocate the link list pointer
    DEALLOCATE(self%a_stack)

  END SUBROUTINE free_stack

  SUBROUTINE push(self, num)
    !a subtroutine for pushing a new 
    !element on top of the stack
    CLASS(stack)::self
    INTEGER, INTENT(IN) :: num

    IF (self%count .EQ. self%stack_size) THEN
        PRINT*, "Can't push", num, ". The stack is full"
    ELSE

      !set on top of the stack
      CALL self%a_stack%push_front(num) 

      !increment count
      self%count = self%count + 1

    END IF
  END SUBROUTINE push

  INTEGER FUNCTION pop(self)
    !a function that returns 
    !element at the top and decrements the 
    !top index
    CLASS(stack)::self
    TYPE(node), POINTER :: temp_node

    IF (self%count .EQ. 0) THEN !stack is empty
      pop = 0
    ELSE
      !return the value of the top data
      pop = self%a_stack%head%data

      !Keep a temporary pointer to the current head
      temp_node => self%a_stack%head

      !move the head to the next node
      self%a_stack%head=>self%a_stack%head%next

      ! Deallocate the old head node
      DEALLOCATE(temp_node)

      !decrement the count
      self%count = self%count - 1

    END IF
END FUNCTION pop

INTEGER FUNCTION length(self)
  !a function that returns the 
  !current number of elements in the
  !stack
  CLASS(stack)::self
  length = self%count
END FUNCTION length

END MODULE stack_llist