MODULE sorting
  IMPLICIT NONE
  PRIVATE
  PUBLIC :: simplesort, quicksort, bubblesort, insertionsort, mergesort, hybridsort
CONTAINS

  ! pathetically bad sorting algorithm:
  ! loop over all unique pairs and swap the values
  ! if the left element is larger than the right one.
  SUBROUTINE simplesort(dat)
    IMPLICIT NONE
    REAL,DIMENSION(:),INTENT(inout) :: dat
    INTEGER :: num, i, j
    REAL :: tmp

    num = SIZE(dat,1)
    IF (num < 2) RETURN
    DO i=1,num-1
        DO j=i+1,num
            IF (dat(i) > dat(j)) THEN
                tmp = dat(i)
                dat(i) = dat(j)
                dat(j) = tmp
            END IF
        END DO
    END DO
  END SUBROUTINE simplesort

  ! quicksort implementation via recursion
  ! top-level takes whole array, recursions work on subsets.
  ! pick pivot element and recursively sort the two sublists.
  SUBROUTINE quicksort(dat)
    IMPLICIT NONE
    REAL,DIMENSION(:),INTENT(inout) :: dat
    INTEGER :: num, p

    num = SIZE(dat,1)
    IF (num < 2) RETURN

    p = select_pivot(dat,1,num)
    CALL quicksort_recurse(dat,1,p-1)
    CALL quicksort_recurse(dat,p+1,num)
  END SUBROUTINE quicksort

  RECURSIVE SUBROUTINE quicksort_recurse(dat,left,right)
    IMPLICIT NONE
    REAL,DIMENSION(:),INTENT(inout) :: dat
    INTEGER,INTENT(in) :: left, right
    INTEGER :: p

    IF (left < right) THEN
        p = select_pivot(dat,left,right)
        CALL quicksort_recurse(dat,left,p-1)
        CALL quicksort_recurse(dat,p+1,right)
    END IF
  END SUBROUTINE quicksort_recurse

  ! core step in quicksort. pick pivot value. then swap
  ! array elements so that smaller values are to the left of
  ! it and all larger values to the right. store pivot in
  ! the remaining spot. this element is now in its final location.
  ! return the index of the pivot element.
  ! The choice of the pivot is arbitrary, but crucial for getting
  ! good performance with presorted data.
  RECURSIVE FUNCTION select_pivot(dat,left,right) RESULT(i)
    IMPLICIT NONE
    REAL,DIMENSION(:),INTENT(inout) :: dat
    INTEGER :: i, j, right, left
    REAL :: tmp, pivot

    ! this is the classic choice of pivot element, assuming random data
    pivot = dat(right)
    ! an element in the middle is a much better choice for presorted data
    ! swap it with the rightmost element.
    ! pivot = dat((left+right)/2)
    ! dat((left+right)/2) = dat(right)
    i = left
    DO j=left,right-1
        IF (pivot > dat(j)) THEN
            tmp = dat(i)
            dat(i) = dat(j)
            dat(j) = tmp
            i = i+1
        END IF
    END DO
    dat(right) = dat(i)
    dat(i) = pivot
  END FUNCTION select_pivot

  SUBROUTINE bubblesort(dat)
    IMPLICIT NONE
    REAL,DIMENSION(:),INTENT(inout) :: dat
    INTEGER :: i,j, num
    REAL :: temp
    num = SIZE(dat,1)
    
    DO i=1,num-1
      DO j=1,num-i
        IF (dat(i)>=dat(i+1)) THEN
          !swap(dat(j), dat(j+1))
          temp = dat(j)
          dat(j+1) = dat(j)
          dat(i)=temp
        END IF
      END DO
    END DO
    
  END SUBROUTINE bubblesort

  SUBROUTINE insertionsort(dat)
    IMPLICIT NONE 
    
    REAL,DIMENSION(:),INTENT(INOUT)::dat
    INTEGER :: i,j,num
    REAL :: current
    
    !store the size of the array
    num = SIZE(dat,1)
    DO i=2, num
      current = dat(i)
      j = i-1
      DO  WHILE (j>0 .and. current < dat(j))
        dat(j+1)=dat(j)
        j=j-1
      END DO
      dat(j+1)=current
    END DO

  END SUBROUTINE insertionsort

  SUBROUTINE merging(A, l_p, r_p, max, aux)
    IMPLICIT NONE

    REAL, DIMENSION(:), INTENT(INOUT) :: A

    !the number of iterations to do in each merge
    INTEGER, INTENT(IN) :: max 
    !index of the starting element in the left subarray
    INTEGER, INTENT(IN) :: l_p 
    !index of the starting element in the right subarray
    INTEGER, INTENT(IN):: r_p 
    !an auxiliary array
    REAL, DIMENSION(:) :: aux 
    INTEGER :: i,j,k

    i=l_p
    j=r_p

    !perform the merge of the pairs of subarray
    DO k = l_p, max-1
      IF(i < r_p .AND. (j >= max .OR. A(i) <= A(j))) THEN
        aux(k) = A(i)
        i=i+1
      ELSE
        aux(k) = A(j)
        j=j+1
      END IF
    END DO

  END SUBROUTINE merging

  SUBROUTINE mergesort(dat)
    !A subroutine that performs merge sort, uses the merging() subroutine
    IMPLICIT NONE 

    REAL, DIMENSION(:), INTENT(INOUT)::dat
    REAL, DIMENSION(:), ALLOCATABLE:: aux !auxiliary array
    INTEGER :: width ! number of elements in each subarray
    INTEGER :: num !hold the size of the array 
    INTEGER :: i

    !the size of the input array
    num = SIZE(dat,1)

    !allocate the auxiliary 
    ALLOCATE(aux(num)) 

    !the individual elements are the subarrays
    width=1
    DO WHILE (width < num)
      i=1
      DO WHILE (i <= num)
        CALL merging(dat, i, MIN(num+1, i+width), MIN(num+1, i+2*width), aux)
        i=i+2*width
      END DO
      
      !update the data from the auxiliary
      dat=aux

      !double the width
      width = 2*width
    END DO

  END SUBROUTINE mergesort

  SUBROUTINE hybridsort(dat)
    IMPLICIT NONE

    REAL, DIMENSION(:), INTENT(INOUT)::dat
    REAL, DIMENSION(:), ALLOCATABLE:: aux !auxiliary array
    INTEGER :: chunk ! number of elements in each subarray
    INTEGER :: num !hold the size of the array 
    INTEGER :: i,k,iter,begin,rem
    REAL :: current

    chunk = 32
    num = SIZE(dat,1)

    !allocate the auxiliary 
    ALLOCATE(aux(num)) 

    !the number of iterations to do to sort chunks of 32 with insertsort 
    iter = num/chunk
    rem = MOD(num,chunk)

    DO k=1,iter
      begin = (k-1)*chunk + 1
      CALL insertionsort(dat(begin:begin+chunk-1))
    END DO
    
    !insertsort on the remaining elements
    begin = iter*chunk + 1
    CALL insertionsort(dat(begin:begin+rem-1))

    !implement a mergesort with with initial width=chunk
    DO WHILE (chunk < num)
      i=1
      DO WHILE (i <= num)
        CALL merging(dat, i, MIN(num+1, i+chunk), MIN(num+1, i+2*chunk), aux)
        i=i+2*chunk
      END DO
      
      !update the data from the auxiliary
      dat=aux

      !double the chunks
      chunk = 2*chunk
    END DO
  END SUBROUTINE hybridsort


END MODULE sorting
