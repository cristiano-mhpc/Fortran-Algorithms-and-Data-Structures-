PROGRAM test
    USE stack_llist
  
    IMPLICIT NONE
  
    TYPE(stack), POINTER :: my_stack, copy_stack

    INTEGER :: i

    ALLOCATE(my_stack)

    !initialise stack using default constructor
    my_stack = stack()
    PRINT *, "Initialized my_stack."
  
    !populate the stack
    PRINT *, "Populating my stack with push()"
    DO i=1,5
      CALL my_stack%push(10*i)
      PRINT*, "Pushed", 10*i, " to the stack."
    END DO

    PRINT *, "Now my_stack has the following elements:"

    CALL my_stack%a_stack%print_list()

    !instantiate a second stack via copy constructor
    ALLOCATE(copy_stack)
    copy_stack = stack(my_stack)
    PRINT*, "copy_stack is instantiated"


    !print the length of both stacks
    PRINT *, "The length of the my_stack: ", my_stack%length()
    PRINT *, "The length of the copy_stack: ", copy_stack%length()


    !add elements to both stack
    PRINT *, "Adding more elements to my_stack."
    DO i=6,10
      CALL my_stack%push(10*i)
      PRINT*, "Pushed", 10*i, " to the my_stack."
    END DO

    PRINT *, "The items in my_stack now are: "
    CALL my_stack%a_stack%print_list()

    PRINT *, "Adding more elements to copy_stack."
    DO i=18,24
      CALL copy_stack%push(10*i)
      PRINT*, "Pushed", 10*i, " to the copy_stack."
    END DO

    PRINT *, "The items in copy_stack now are: "
    CALL copy_stack%a_stack%print_list()
    
    !print the length of both stacks
    PRINT *, "The length of the my_stack is now: ", my_stack%length()
    PRINT *, "The length of the copy_stack is now: ", copy_stack%length()

    !pop the top of my_stack 
    PRINT *, "poped the head," , my_stack%pop(),  " from my_stack with pop()"
    

    PRINT *, "The items in my_stack now are: "
    CALL my_stack%a_stack%print_list()

    !pop the top of copy_stack 
    PRINT *, "poped the head," , copy_stack%pop(),  " from copy_stack with pop()"

    PRINT *, "The items in copy_stack now are: "
    CALL copy_stack%a_stack%print_list()


    !pop all the elements from my_stack 
    PRINT *, "Removing elements from my_stack with pop()"
    DO WHILE(my_stack%length() .GT. 0) 
       PRINT*, "Poped the element:", my_stack%pop()
    END DO
    
  
    !pop all the elements from the copy_stack 
    PRINT *, "Removing elements from copy_stack with pop()"
    DO WHILE(copy_stack%length() .GT. 0) 
       PRINT*, "Poped the element:", copy_stack%pop()
    END DO


    !print the length of both stacks after pop
    PRINT *, "The length of the my_stack is now : ", my_stack%length()
    PRINT *, "The length of the copy_stack is now: ", copy_stack%length()

    !free up memory used by the stacks
    CALL my_stack%free_stack()
    CALL copy_stack%free_stack()

    DEALLOCATE(my_stack)
    DEALLOCATE(copy_stack)

  
  END PROGRAM test