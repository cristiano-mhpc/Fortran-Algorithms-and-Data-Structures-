MODULE stack_arr
  IMPLICIT NONE
  PUBLIC stack

  TYPE stack
    INTEGER, DIMENSION(:), ALLOCATABLE :: a_stack
    INTEGER :: top
    INTEGER :: stack_size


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

  !the default constructor
  TYPE(stack) FUNCTION stack_default()

    !allocate for 100 integeres by default
    stack_default%stack_size=100
    ALLOCATE(stack_default%a_stack(stack_default%stack_size))

    !the smallest index for an array is 1 in Fortran
    stack_default%top = 0
  END FUNCTION stack_default

  !copy constructor
  TYPE(stack) FUNCTION stack_copy(s)
    TYPE(stack) :: s 
    stack_copy%a_stack = s%a_stack
    stack_copy%top = s%top
    stack_copy%stack_size=s%stack_size
  END FUNCTION stack_copy

  !a destructor
  SUBROUTINE free_stack(self)
    CLASS(stack)::self
    !de allocate the array storage
    DEALLOCATE(self%a_stack)
  END SUBROUTINE free_stack

  SUBROUTINE push(self, num)
    !a subtroutine for pushing a new 
    !element on top of the stack
    CLASS(stack)::self
    INTEGER, INTENT(IN) :: num

    IF (self%top .EQ. self%stack_size) THEN
        PRINT*, "Can't push", num, ". The stack is full"
    ELSE
      !set on top of the stack
      self%a_stack(self%top+1) = num 
      !increment the top member
      self%top = self%top+1
    END IF
  END SUBROUTINE push

  INTEGER FUNCTION pop(self)
    !a function that returns 
    !element at the top and decrements the 
    !top index
    CLASS(stack)::self

    IF (self%top .EQ. 0) THEN !stack is empty
      pop = 0
    ELSE
      !return the value of the top element
      pop = self%a_stack(self%top)

      !decrement the top element
      self%top = self%top - 1
    END IF
END FUNCTION pop

INTEGER FUNCTION length(self)
  !a function that returns the 
  !current number of elements in the
  !stack
  CLASS(stack)::self
  length = self%top
END FUNCTION length

END MODULE stack_arr