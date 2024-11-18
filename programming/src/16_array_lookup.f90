
PROGRAM array_lookup

  USE hash_table
  USE C_BST

  IMPLICIT NONE

  TYPE(a_llist),POINTER :: my_llist
  TYPE(a_hashtable),POINTER :: best_hashtable
  TYPE(BST),POINTER :: best_tree

  INTEGER :: num, i, j, k
  REAL :: chk, rv, time1, time2
  INTEGER, ALLOCATABLE, DIMENSION(:) :: idx
  TYPE(pair),ALLOCATABLE,DIMENSION(:) :: dat
  TYPE(pair) :: p
  INTEGER, PARAMETER :: nlook = 5000

  READ(5,*) num
  ALLOCATE(dat(num))
  READ(5,*) (dat(i),i=1,num)
  READ(5,*) chk

  !allocate the data structures
  ALLOCATE(my_llist)
  ALLOCATE(best_hashtable)
  ALLOCATE(best_tree)
  
  !instantiate the hashtable
  best_hashtable = a_hashtable(num)

  ! XXX fill linked list, hash table, and BST with items from dat() here
  DO i=1,num
    CALL my_llist%push_front(dat(i))
    CALL best_hashtable%add_item(dat(i))
    CALL best_tree%add_item(dat(i))
  END DO

  ! fill idx array with randomly selected keys
  CALL RANDOM_SEED()
  ALLOCATE(idx(nlook))
  DO i=1,nlook
      CALL RANDOM_NUMBER(rv)
      j = INT(rv*num)+1
      idx(i) = dat(j)%key
  END DO

  chk = 0
  CALL CPU_TIME(time1)
  DO k=1,1000
      DO i=1,nlook
          DO j=1,num
              IF (dat(j)%key == idx(i)) THEN
                  p = dat(j)
                  EXIT
              END IF
          END DO
          chk=chk+p%key
      END DO
  END DO
  CALL CPU_TIME(time2)
  WRITE(*,FMT=666) nlook, 'array value lookups', (time2-time1)
  WRITE(*,*) 'Checksum:', chk

  chk = 0
  CALL CPU_TIME(time1)
  DO k=1,1000
      DO i=1,nlook
          ! XXX do linked list or hash table lookups here
          p = my_llist%search(idx(i))
          chk = chk + p%key
      END DO
  END DO
  CALL CPU_TIME(time2)
  WRITE(*,FMT=666) nlook, 'llist lookups', (time2-time1)
  WRITE(*,*) 'Checksum:', chk


  chk = 0
  CALL CPU_TIME(time1)
  DO k=1,1000
      DO i=1,nlook
          ! XXX do linked list or hash table lookups here
          p = best_hashtable%search_item(idx(i))
          chk = chk + p%key
      END DO
  END DO
  CALL CPU_TIME(time2)
  WRITE(*,FMT=666) nlook, 'hashtable lookups', (time2-time1)
  WRITE(*,*) 'Checksum:', chk


  chk = 0
  CALL CPU_TIME(time1)
  DO k=1,1000
      DO i=1,nlook
          ! XXX do ltree lookups here
          p = best_tree%locate_item(idx(i))
          chk = chk + p%key
      END DO
  END DO
  CALL CPU_TIME(time2)
  WRITE(*,FMT=666) nlook, 'BST lookups', (time2-time1)
  WRITE(*,*) 'Checksum:', chk


  !XXX free all allocated data
  !deallocate the linked list
  CALL my_llist%delete_list()
  DEALLOCATE(my_llist)
  
  ! deallocate the hash table
  CALL best_hashtable%delete_table()
  DEALLOCATE(best_hashtable)

  !deallocate the BST
  CALL best_tree%free_tree()
  DEALLOCATE(best_tree)

  DEALLOCATE(dat,idx)
666 FORMAT (' Performing',I8,1X,A20,1X,'took:',F12.6,' ms')     
END PROGRAM array_lookup
