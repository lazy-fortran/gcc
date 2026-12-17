! { dg-do run }
! PR fortran/85547
! A nested character array constructor with a run-time type-spec length
! inside an implied-do loop, assigned to a deferred-length variable.

program array_constructor_typespec_5
  implicit none
  integer :: n = 4, m = 2, i
  character(len=:), allocatable :: z(:)

  z = [character(len=n) :: ([character(len=m) :: "abc"], i = 1, 2)]
  if (len (z) /= 4 .or. size (z) /= 2) stop 1
  if (z(1) /= "ab" .or. z(2) /= "ab") stop 2

  z = [character(len=n) :: ([character(len=i) :: "abc"], i = 1, 2)]
  if (len (z) /= 4 .or. size (z) /= 2) stop 3
  if (z(1) /= "a" .or. z(2) /= "ab") stop 4

  z(:) = [character(len=n) :: ([character(len=i) :: "xyz"], i = 2, 3)]
  if (z(1) /= "xy" .or. z(2) /= "xyz") stop 5

  z = [character(len=m) :: ([character(len=n) :: "abc"], i = 1, 3)]
  if (len (z) /= 2 .or. size (z) /= 3) stop 6
  if (any (z /= "ab")) stop 7
  deallocate (z)
end program array_constructor_typespec_5
