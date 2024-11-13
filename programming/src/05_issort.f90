PROGRAM readfloat
    USE list_tools

    IMPLICIT NONE
      
    !declare variables
    INTEGER :: size
    REAL, DIMENSION(:), ALLOCATABLE::numbers
  
      
    !read-in the size of the array and allocate 
    READ(*,*) size
    ALLOCATE (numbers(size))
        
    !read in the array elements with a do-loop
    READ(*,*) numbers(:)
      
    !call the is_sorted function 
    IF (is_sorted(numbers, ascending)) THEN
        PRINT *, "The array is sorted in ascending manner."
      ELSE
        PRINT *, "The array is not sorted in ascending manner."
    END IF
      
    !Deallocate numbers
    DEALLOCATE(numbers)
      
      
END PROGRAM readfloat