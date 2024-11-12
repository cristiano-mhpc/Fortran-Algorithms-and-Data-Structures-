MODULE list_tools

  CONTAINS
  LOGICAL FUNCTION is_sorted(arr)
!   Function to check if the array is sorted
    IMPLICIT NONE
      
    REAL, INTENT(IN), DIMENSION(:) :: arr
    INTEGER :: j
    
    is_sorted = .TRUE.
    DO j = 1, SIZE(arr) - 1
      IF (arr(j) > arr(j + 1)) THEN
        is_sorted = .FALSE.
        RETURN
      END IF
    END DO
  END FUNCTION is_sorted
  

END MODULE