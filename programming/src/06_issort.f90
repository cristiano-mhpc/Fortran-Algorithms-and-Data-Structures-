PROGRAM readint
  USE list_tools
  IMPLICIT NONE
  INTEGER :: size
  INTEGER, DIMENSION(:), ALLOCATABLE :: numbers
  LOGICAL :: is_sorted
  

  ! Read-in the size of the array and allocate
  READ(*,*) size
  ALLOCATE(numbers(size))
      
  ! Read in the array elements with a do-loop
  READ(*,*) numbers(:)

  ! Call the is_sorted function
  IF (is_sorted_int(numbers,ascending)) THEN
    PRINT *, "The array is sorted in ascending manner."
  ELSE
    PRINT *, "The array is not sorted in ascending manner."
  END IF

  ! Deallocate the numbers
  DEALLOCATE(numbers)

END PROGRAM readint
