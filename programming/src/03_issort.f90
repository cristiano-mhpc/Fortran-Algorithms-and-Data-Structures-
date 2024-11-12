LOGICAL FUNCTION is_sorted(arr)
! Function to check if the array is sorted
  IMPLICIT NONE
  
  INTEGER, INTENT(IN), DIMENSION(:) :: arr
  INTEGER :: j

  is_sorted = .TRUE.
  DO j = 1, SIZE(arr) - 1
    IF (arr(j) > arr(j + 1)) THEN
      is_sorted = .FALSE.
      RETURN
    END IF
  END DO
END FUNCTION is_sorted



PROGRAM readint
  IMPLICIT NONE
  INTEGER :: size
  INTEGER, DIMENSION(:), ALLOCATABLE :: numbers
  LOGICAL :: is_sorted
  
  INTERFACE is_sorted
    FUNCTION is_sorted(arr)
!     Function to check if the array is sorted
      IMPLICIT NONE
    
      INTEGER, INTENT(IN), DIMENSION(:) :: arr
      INTEGER :: j
  
  END FUNCTION is_sorted

  END INTERFACE

  ! Read-in the size of the array and allocate
  READ(*,*) size
  ALLOCATE(numbers(size))
      
  ! Read in the array elements with a do-loop
  READ(*,*) numbers(:)

  ! Call the is_sorted function
  IF (is_sorted(numbers)) THEN
    PRINT *, "The array is sorted in ascending manner."
  ELSE
    PRINT *, "The array is not sorted in ascending manner."
  END IF

  ! Deallocate the numbers
  DEALLOCATE(numbers)

END PROGRAM readint
