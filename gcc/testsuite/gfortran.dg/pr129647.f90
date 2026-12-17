! { dg-do run }
! { dg-options "-O2 -fdump-tree-original" }
!
! PR fortran/129647
! A write through a pointer component of the dynamic type of an
! INTENT(IN) CLASS dummy was lost in the caller, because the dummy got
! the fnspec 'r' when its declared type had no pointer components.

module m
  implicit none
  type :: base
  end type
  type, extends(base) :: t
    integer, pointer :: p => null()
  end type
contains
  subroutine set_star (x)
    class(*), intent(in) :: x
    select type (x)
    type is (t)
      x%p = 1
    end select
  end subroutine

  subroutine set_base (x)
    class(base), intent(in) :: x
    select type (x)
    type is (t)
      x%p = 2
    end select
  end subroutine
end module

program main
  use m
  implicit none
  if (via_star () /= 1) stop 1
  if (via_base () /= 2) stop 2
contains
  integer function via_star ()
    integer, target :: i
    type(t) :: c
    i = 0
    c%p => i
    call set_star (c)
    via_star = i
  end function

  integer function via_base ()
    integer, target :: i
    type(t) :: c
    i = 0
    c%p => i
    call set_base (c)
    via_base = i
  end function
end program

! { dg-final { scan-tree-dump-not {fn spec \(". r "\)} "original" } }
