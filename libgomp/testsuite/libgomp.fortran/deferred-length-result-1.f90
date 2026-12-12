! { dg-do run }
!
! The length of a deferred-length character function result is returned
! through a temporary of the caller.  That temporary must be automatic:
! a static one is shared by the threads that run the same call, which
! then see each other's lengths.

module m
  implicit none
contains
  function word (k) result (s)
    integer, intent(in) :: k
    character(len=:), allocatable :: s
    s = repeat ('x', mod (k, 97) + 1)
  end function word

  subroutine check (k, bad)
    integer, intent(in) :: k
    integer, intent(inout) :: bad
    character(len=:), allocatable :: t
    t = word (k)
    if (len (t) /= mod (k, 97) + 1) bad = bad + 1
  end subroutine check
end module m

program main
  use m
  implicit none
  integer :: k, bad
  bad = 0
  !$omp parallel do num_threads(8) reduction(+:bad)
  do k = 1, 400000
    call check (k, bad)
  end do
  !$omp end parallel do
  if (bad /= 0) stop 1
end program main
