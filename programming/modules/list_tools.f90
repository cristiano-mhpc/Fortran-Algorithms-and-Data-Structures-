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
        !check if descending         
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
    LOGICAL, OPTIONAL :: flag
    INTEGER, INTENT(IN), DIMENSION(:) :: arr
    INTEGER :: j
    
    is_sorted_int = .TRUE.

    IF (PRESENT(flag)) THEN
     !Check if ascending
      IF (flag) THEN
        DO j = 1, SIZE(arr) - 1
          IF (arr(j) > arr(j + 1)) THEN
            is_sorted_int = .FALSE.
            RETURN
          END IF
        END DO
      ELSE
        !Check if descending         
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


  LOGICAL FUNCTION is_sorted_pair(arr, flag1, flag2)
    !A function that checks whether the keys or values 
    !of an array of pairs are sorted either descending or 
    !ascending. 

    !specifies whether to check for ascending(T) or descending(F) 
    LOGICAL, OPTIONAL :: flag1
    
    !specified whether to check the sorting by_value(T) or by_key(F)
    LOGICAL, OPTIONAL :: flag2

    TYPE(pair), INTENT(IN), DIMENSION(:) :: arr
    INTEGER :: j

    IF (PRESENT(flag1)) THEN
      IF (PRESENT(flag2)) THEN
        If (flag1) THEN!check if ascending
          IF(flag2) THEN !check if ascending by key
            DO j = 1, SIZE(arr) - 1
              IF (arr(j)%key > arr(j + 1)%key) THEN
                is_sorted_pair = .FALSE.
                RETURN
              END IF
            END DO
          ELSE !check if ascending by value
            DO j = 1, SIZE(arr) - 1
              IF (arr(j)%value > arr(j + 1)%value) THEN
                is_sorted_pair = .FALSE.
                RETURN
              END IF
            END DO

          END IF

        ELSE !check if descending

          IF(flag2) THEN !check if descending by key
            DO j = 1, SIZE(arr) - 1
              IF (arr(j)%key < arr(j + 1)%key) THEN
                is_sorted_pair = .FALSE.
                RETURN
              END IF
            END DO
          ELSE !check if descending by value
            DO j = 1, SIZE(arr) - 1
              IF (arr(j)%value < arr(j + 1)%value) THEN
                is_sorted_pair = .FALSE.
                RETURN
              END IF
            END DO
          END IF
        END IF

      ELSE !default to check if ascending or descending by_key  
        IF (flag2) THEN !check if ascending by_key 
          DO j = 1, SIZE(arr) - 1
            IF (arr(j)%key > arr(j + 1)%key) THEN
              is_sorted_pair = .FALSE.
              RETURN
            END IF
          END DO
        ELSE !check if descending by_key 
          DO j = 1, SIZE(arr) - 1
            IF (arr(j)%key < arr(j + 1)%key) THEN
              is_sorted_pair = .FALSE.
              RETURN
            END IF
          END DO
        END IF


      END IF 

    ELSE !default to check if ascending by key
      DO j = 1, SIZE(arr) - 1
        IF (arr(j)%key > arr(j + 1)%key) THEN
          is_sorted_pair = .FALSE.
          RETURN
        END IF
      END DO
         
    END IF

  END FUNCTION is_sorted_pair


  ! pick two randomly chosen elements in array 'dat'
  ! and swap them. do this 'count' times.
  SUBROUTINE swap(dat,count)
    IMPLICIT NONE
    REAL, DIMENSION(:),INTENT(inout) :: dat
    INTEGER, INTENT(in) :: count
    REAL,DIMENSION(2) :: rval
    INTEGER :: i,num,i1,i2
    REAL :: tmp
  
    num = SIZE(dat,1)
    DO i=1,count
        ! pick two elements at random
        CALL RANDOM_NUMBER(rval)
        rval = rval*REAL(num)+0.5
        i1 = INT(rval(1))
        i2 = INT(rval(2))
        ! paranoia check to avoid out-of-bounds access
        IF ((i1 < 1) .OR. (i1 > num) .OR. (i2 < 1) .OR. (i2 > num)) CYCLE
        ! swap the elements
        tmp = dat(i1)
        dat(i1) = dat(i2)
        dat(i2) = tmp
    END DO
  END SUBROUTINE swap




END MODULE

