! { dg-do run }
! PR fortran/85547
! Character array constructors with a type-spec length that is not
! constant, in MAXVAL and MERGE, in the length of a module function
! result, and nested in another constructor.

module array_constructor_typespec_4_m
  implicit none
contains
  function pair (n) result (r)
    integer, intent(in) :: n
    character(len=len([character(len=n) :: "a"])) :: r(2)
    r = [character(len=n) :: "abcdef", "g"]
  end function pair
end module array_constructor_typespec_4_m

program array_constructor_typespec_4
  use array_constructor_typespec_4_m
  implicit none
  integer :: n = 3, m = 2, i
  character(len=4) :: f(2)
  character(len=:), allocatable :: z(:)

  if (maxval ([character(len=n) :: "ab", "c"]) /= "c") stop 1
  if (len (maxval ([character(len=n) :: "ab", "c"])) /= 3) stop 2

  z = merge ([character(len=n) :: "ab", "c"], ["xxxx", "yyyy"], .true.)
  if (len (z) /= 3) stop 3
  if (z(1) /= "ab" .or. z(2) /= "c") stop 4

  if (len (pair (n)) /= 3) stop 5
  z = pair (n)
  if (z(1) /= "abc" .or. z(2) /= "g") stop 6
  if (len (pair (-1)) /= 0) stop 7

  n = 4
  z = [character(len=n) :: [character(len=m) :: "abcdef", "g"], "x"]
  if (len (z) /= 4 .or. size (z) /= 3) stop 8
  if (z(1) /= "ab" .or. z(2) /= "g" .or. z(3) /= "x") stop 9

  f = [character(len=n) :: ([character(len=m) :: "abc"], i = 1, 2)]
  if (f(1) /= "ab" .or. f(2) /= "ab") stop 10
  f = [character(len=n) :: ([character(len=i) :: "abc"], i = 1, 2)]
  if (f(1) /= "a" .or. f(2) /= "ab") stop 11
end program array_constructor_typespec_4
