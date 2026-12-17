! { dg-do compile }
! PR fortran/85547
! A nested character array constructor with a run-time type-spec length
! inside an implied-do loop, assigned to a deferred-length variable.

program array_constructor_typespec_5
  implicit none
  integer :: n = 4, m = 2, i
  character(len=:), allocatable :: z(:)

  z = [character(len=n) :: ([character(len=m) :: "abc"], i = 1, 2)] ! { dg-error "not implemented yet" }
end program array_constructor_typespec_5
