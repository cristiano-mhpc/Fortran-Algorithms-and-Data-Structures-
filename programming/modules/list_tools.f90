MODULE list_tools
  USE list_types
  
  LOGICAL, PARAMETER :: ascending = .TRUE.
  LOGICAL, PARAMETER :: descending = .FALSE.


  LOGICAL, PARAMETER :: by_key = .TRUE.
  LOGICAL, PARAMETER :: by_value = .FALSE.


  INTERFACE is_sorted
    MODULE PROCEDURE is_sorted_int, is_sorted_real, is_sorted_pair
  END INTERFACE

  

  CONTAINS
  LOGICAL FUNCTION is_sorted_real(arr, flag)
!   Function to check if the array is sorted
    IMPLICIT NONE
    !A flag to indicate the sorting direction
    LOGICAL, OPTIONAL :: flag
    REAL, INTENT(IN), DIMENSION(:) :: arr
    INTEGER :: j
    
    is_sorted_real = .TRUE.

    IF (PRESENT(flag)) THEN
     !Check if ascending
      IF (flag) THEN
        DO j = 1, SIZE(arr) - 1
          IF (arr(j) > arr(j + 1)) THEN
            is_sorted_real = .FALSE.
            RETURN
          END IF
        END DO
      ELSE
        !Any other integer flag checks if descending         
        DO j = 1, SIZE(arr) - 1
          IF (arr(j) < arr(j + 1)) THEN
            is_sorted_real = .FALSE.
            RETURN
          END IF
        END DO
      END IF
    ELSE
      !If no flag then just check if ascending
      DO j = 1, SIZE(arr) - 1
        IF (arr(j) > arr(j + 1)) THEN
          is_sorted_real = .FALSE.
          RETURN
        END IF
      END DO
    END IF

  END FUNCTION is_sorted_real
  

  LOGICAL FUNCTION is_sorted_int(arr, flag)
!   Function to check if the array is sorted
    IMPLICIT NONE
    !A flag to indicate the sorting direction
    INTEGER, OPTIONAL :: flag
    INTEGER, INTENT(IN), DIMENSION(:) :: arr
    INTEGER :: j
    
    is_sorted_int = .TRUE.

    IF (PRESENT(flag)) THEN
     !Check if ascending
      IF (flag == 0) THEN
        DO j = 1, SIZE(arr) - 1
          IF (arr(j) > arr(j + 1)) THEN
            is_sorted_int = .FALSE.
            RETURN
          END IF
        END DO
      ELSE
        !Any other flag checks if descending         
        DO j = 1, SIZE(arr) - 1
          IF (arr(j) < arr(j + 1)) THEN
            is_sorted_int = .FALSE.
            RETURN
          END IF
        END DO
      END IF
    ELSE
      !If no flag then just check if ascending
      DO j = 1, SIZE(arr) - 1
        IF (arr(j) > arr(j + 1)) THEN
          is_sorted_int = .FALSE.
          RETURN
        END IF
      END DO
    END IF

  END FUNCTION is_sorted_int


  FUNCTION is_sorted_pair(arr, flag1, flag2)
    !A function that checks whether the keys or values 
    !of an array of pairs are sorted either descending or 
    !ascending. 

    !specifies whether to check for ascending(T) or descending(F) 
    INTEGER, OPTIONAL :: flag1
    
    !specified whether to check the sorting by_value(T) or by_key(F)
    INTEGER, OPTIONAL :: flag2

    TYPE(pair), INTENT(IN), DIMENSION(:) :: arr
    INTEGER :: j

  END FUNCTION is_sorted_pair







END MODULE
