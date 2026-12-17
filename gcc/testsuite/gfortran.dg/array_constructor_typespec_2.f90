! { dg-do run }
! PR fortran/85547
! A character array constructor with a type-spec has elements of the
! type-spec length, also when that length is not constant, zero or
! negative.  Used as an actual argument, as the selector of ASSOCIATE and in LEN.

program array_constructor_typespec_2
  implicit none
  character(:), allocatable :: dfr
  character(len=3) :: sh = "abc"
  character(len=12) :: lg = "abcdefghijkl"
  integer :: n = 8, z = 0, neg = -2, i

  dfr = "xyz"
  ! constant length, literals
  call chk ([character(len=8) :: "ab", "cde"], 8, 2, "ab|cde", 1)
  if (len ([character(len=8) :: "ab", "cde"]) /= 8) stop 2
  associate (t => [character(len=8) :: "ab", "cde"])
    call chk (t, 8, 2, "ab|cde", 3)
  end associate
  ! constant length, deferred-length variable
  call chk ([character(len=8) :: dfr, "q"], 8, 2, "xyz|q", 4)
  if (len ([character(len=8) :: dfr, "q"]) /= 8) stop 5
  associate (t => [character(len=8) :: dfr, "q"])
    call chk (t, 8, 2, "xyz|q", 6)
  end associate
  ! constant length, shorter variable
  call chk ([character(len=8) :: sh, sh], 8, 2, "abc|abc", 7)
  if (len ([character(len=8) :: sh, sh]) /= 8) stop 8
  associate (t => [character(len=8) :: sh, sh])
    call chk (t, 8, 2, "abc|abc", 9)
  end associate
  ! constant length, longer variable
  call chk ([character(len=8) :: lg, sh], 8, 2, "abcdefgh|abc", 10)
  if (len ([character(len=8) :: lg, sh]) /= 8) stop 11
  associate (t => [character(len=8) :: lg, sh])
    call chk (t, 8, 2, "abcdefgh|abc", 12)
  end associate
  ! constant length, function result
  call chk ([character(len=8) :: twice (dfr), "q"], 8, 2, "xyzxyz|q", 13)
  if (len ([character(len=8) :: twice (dfr), "q"]) /= 8) stop 14
  associate (t => [character(len=8) :: twice (dfr), "q"])
    call chk (t, 8, 2, "xyzxyz|q", 15)
  end associate
  ! constant length, nested constructor
  call chk ([character(len=8) :: ["ab", "cd"], "e"], 8, 3, "ab|cd|e", 16)
  if (len ([character(len=8) :: ["ab", "cd"], "e"]) /= 8) stop 17
  associate (t => [character(len=8) :: ["ab", "cd"], "e"])
    call chk (t, 8, 3, "ab|cd|e", 18)
  end associate
  ! constant length, implied-do
  call chk ([character(len=8) :: (repeat ("w", i), i = 1, 3)], 8, 3, "w|ww|www", 19)
  if (len ([character(len=8) :: (repeat ("w", i), i = 1, 3)]) /= 8) stop 20
  associate (t => [character(len=8) :: (repeat ("w", i), i = 1, 3)])
    call chk (t, 8, 3, "w|ww|www", 21)
  end associate
  ! nonconstant length, literals
  call chk ([character(len=n) :: "ab", "cde"], 8, 2, "ab|cde", 22)
  if (len ([character(len=n) :: "ab", "cde"]) /= 8) stop 23
  associate (t => [character(len=n) :: "ab", "cde"])
    call chk (t, 8, 2, "ab|cde", 24)
  end associate
  ! nonconstant length, deferred-length variable
  call chk ([character(len=n) :: dfr, "q"], 8, 2, "xyz|q", 25)
  if (len ([character(len=n) :: dfr, "q"]) /= 8) stop 26
  associate (t => [character(len=n) :: dfr, "q"])
    call chk (t, 8, 2, "xyz|q", 27)
  end associate
  ! nonconstant length, shorter variable
  call chk ([character(len=n) :: sh, sh], 8, 2, "abc|abc", 28)
  if (len ([character(len=n) :: sh, sh]) /= 8) stop 29
  associate (t => [character(len=n) :: sh, sh])
    call chk (t, 8, 2, "abc|abc", 30)
  end associate
  ! nonconstant length, longer variable
  call chk ([character(len=n) :: lg, sh], 8, 2, "abcdefgh|abc", 31)
  if (len ([character(len=n) :: lg, sh]) /= 8) stop 32
  associate (t => [character(len=n) :: lg, sh])
    call chk (t, 8, 2, "abcdefgh|abc", 33)
  end associate
  ! nonconstant length, function result
  call chk ([character(len=n) :: twice (dfr), "q"], 8, 2, "xyzxyz|q", 34)
  if (len ([character(len=n) :: twice (dfr), "q"]) /= 8) stop 35
  associate (t => [character(len=n) :: twice (dfr), "q"])
    call chk (t, 8, 2, "xyzxyz|q", 36)
  end associate
  ! nonconstant length, nested constructor
  call chk ([character(len=n) :: ["ab", "cd"], "e"], 8, 3, "ab|cd|e", 37)
  if (len ([character(len=n) :: ["ab", "cd"], "e"]) /= 8) stop 38
  associate (t => [character(len=n) :: ["ab", "cd"], "e"])
    call chk (t, 8, 3, "ab|cd|e", 39)
  end associate
  ! nonconstant length, implied-do
  call chk ([character(len=n) :: (repeat ("w", i), i = 1, 3)], 8, 3, "w|ww|www", 40)
  if (len ([character(len=n) :: (repeat ("w", i), i = 1, 3)]) /= 8) stop 41
  associate (t => [character(len=n) :: (repeat ("w", i), i = 1, 3)])
    call chk (t, 8, 3, "w|ww|www", 42)
  end associate
  ! zero length, literals
  call chk ([character(len=0) :: "ab", "cde"], 0, 2, "|", 43)
  if (len ([character(len=0) :: "ab", "cde"]) /= 0) stop 44
  associate (t => [character(len=0) :: "ab", "cde"])
    call chk (t, 0, 2, "|", 45)
  end associate
  ! zero length, deferred-length variable
  call chk ([character(len=0) :: dfr, "q"], 0, 2, "|", 46)
  if (len ([character(len=0) :: dfr, "q"]) /= 0) stop 47
  associate (t => [character(len=0) :: dfr, "q"])
    call chk (t, 0, 2, "|", 48)
  end associate
  ! zero length, shorter variable
  call chk ([character(len=0) :: sh, sh], 0, 2, "|", 49)
  if (len ([character(len=0) :: sh, sh]) /= 0) stop 50
  associate (t => [character(len=0) :: sh, sh])
    call chk (t, 0, 2, "|", 51)
  end associate
  ! zero length, longer variable
  call chk ([character(len=0) :: lg, sh], 0, 2, "|", 52)
  if (len ([character(len=0) :: lg, sh]) /= 0) stop 53
  associate (t => [character(len=0) :: lg, sh])
    call chk (t, 0, 2, "|", 54)
  end associate
  ! zero length, function result
  call chk ([character(len=0) :: twice (dfr), "q"], 0, 2, "|", 55)
  if (len ([character(len=0) :: twice (dfr), "q"]) /= 0) stop 56
  associate (t => [character(len=0) :: twice (dfr), "q"])
    call chk (t, 0, 2, "|", 57)
  end associate
  ! zero length, nested constructor
  call chk ([character(len=0) :: ["ab", "cd"], "e"], 0, 3, "||", 58)
  if (len ([character(len=0) :: ["ab", "cd"], "e"]) /= 0) stop 59
  associate (t => [character(len=0) :: ["ab", "cd"], "e"])
    call chk (t, 0, 3, "||", 60)
  end associate
  ! zero length, implied-do
  call chk ([character(len=0) :: (repeat ("w", i), i = 1, 3)], 0, 3, "||", 61)
  if (len ([character(len=0) :: (repeat ("w", i), i = 1, 3)]) /= 0) stop 62
  associate (t => [character(len=0) :: (repeat ("w", i), i = 1, 3)])
    call chk (t, 0, 3, "||", 63)
  end associate
  ! nonconstant zero length, literals
  call chk ([character(len=z) :: "ab", "cde"], 0, 2, "|", 64)
  if (len ([character(len=z) :: "ab", "cde"]) /= 0) stop 65
  associate (t => [character(len=z) :: "ab", "cde"])
    call chk (t, 0, 2, "|", 66)
  end associate
  ! nonconstant zero length, deferred-length variable
  call chk ([character(len=z) :: dfr, "q"], 0, 2, "|", 67)
  if (len ([character(len=z) :: dfr, "q"]) /= 0) stop 68
  associate (t => [character(len=z) :: dfr, "q"])
    call chk (t, 0, 2, "|", 69)
  end associate
  ! nonconstant zero length, shorter variable
  call chk ([character(len=z) :: sh, sh], 0, 2, "|", 70)
  if (len ([character(len=z) :: sh, sh]) /= 0) stop 71
  associate (t => [character(len=z) :: sh, sh])
    call chk (t, 0, 2, "|", 72)
  end associate
  ! nonconstant zero length, longer variable
  call chk ([character(len=z) :: lg, sh], 0, 2, "|", 73)
  if (len ([character(len=z) :: lg, sh]) /= 0) stop 74
  associate (t => [character(len=z) :: lg, sh])
    call chk (t, 0, 2, "|", 75)
  end associate
  ! nonconstant zero length, function result
  call chk ([character(len=z) :: twice (dfr), "q"], 0, 2, "|", 76)
  if (len ([character(len=z) :: twice (dfr), "q"]) /= 0) stop 77
  associate (t => [character(len=z) :: twice (dfr), "q"])
    call chk (t, 0, 2, "|", 78)
  end associate
  ! nonconstant zero length, nested constructor
  call chk ([character(len=z) :: ["ab", "cd"], "e"], 0, 3, "||", 79)
  if (len ([character(len=z) :: ["ab", "cd"], "e"]) /= 0) stop 80
  associate (t => [character(len=z) :: ["ab", "cd"], "e"])
    call chk (t, 0, 3, "||", 81)
  end associate
  ! nonconstant zero length, implied-do
  call chk ([character(len=z) :: (repeat ("w", i), i = 1, 3)], 0, 3, "||", 82)
  if (len ([character(len=z) :: (repeat ("w", i), i = 1, 3)]) /= 0) stop 83
  associate (t => [character(len=z) :: (repeat ("w", i), i = 1, 3)])
    call chk (t, 0, 3, "||", 84)
  end associate
  ! negative length, literals
  call chk ([character(len=-2) :: "ab", "cde"], 0, 2, "|", 85)
  if (len ([character(len=-2) :: "ab", "cde"]) /= 0) stop 86
  associate (t => [character(len=-2) :: "ab", "cde"])
    call chk (t, 0, 2, "|", 87)
  end associate
  ! negative length, deferred-length variable
  call chk ([character(len=-2) :: dfr, "q"], 0, 2, "|", 88)
  if (len ([character(len=-2) :: dfr, "q"]) /= 0) stop 89
  associate (t => [character(len=-2) :: dfr, "q"])
    call chk (t, 0, 2, "|", 90)
  end associate
  ! negative length, shorter variable
  call chk ([character(len=-2) :: sh, sh], 0, 2, "|", 91)
  if (len ([character(len=-2) :: sh, sh]) /= 0) stop 92
  associate (t => [character(len=-2) :: sh, sh])
    call chk (t, 0, 2, "|", 93)
  end associate
  ! negative length, longer variable
  call chk ([character(len=-2) :: lg, sh], 0, 2, "|", 94)
  if (len ([character(len=-2) :: lg, sh]) /= 0) stop 95
  associate (t => [character(len=-2) :: lg, sh])
    call chk (t, 0, 2, "|", 96)
  end associate
  ! negative length, function result
  call chk ([character(len=-2) :: twice (dfr), "q"], 0, 2, "|", 97)
  if (len ([character(len=-2) :: twice (dfr), "q"]) /= 0) stop 98
  associate (t => [character(len=-2) :: twice (dfr), "q"])
    call chk (t, 0, 2, "|", 99)
  end associate
  ! negative length, nested constructor
  call chk ([character(len=-2) :: ["ab", "cd"], "e"], 0, 3, "||", 100)
  if (len ([character(len=-2) :: ["ab", "cd"], "e"]) /= 0) stop 101
  associate (t => [character(len=-2) :: ["ab", "cd"], "e"])
    call chk (t, 0, 3, "||", 102)
  end associate
  ! negative length, implied-do
  call chk ([character(len=-2) :: (repeat ("w", i), i = 1, 3)], 0, 3, "||", 103)
  if (len ([character(len=-2) :: (repeat ("w", i), i = 1, 3)]) /= 0) stop 104
  associate (t => [character(len=-2) :: (repeat ("w", i), i = 1, 3)])
    call chk (t, 0, 3, "||", 105)
  end associate
  ! nonconstant negative length, literals
  call chk ([character(len=neg) :: "ab", "cde"], 0, 2, "|", 106)
  if (len ([character(len=neg) :: "ab", "cde"]) /= 0) stop 107
  associate (t => [character(len=neg) :: "ab", "cde"])
    call chk (t, 0, 2, "|", 108)
  end associate
  ! nonconstant negative length, deferred-length variable
  call chk ([character(len=neg) :: dfr, "q"], 0, 2, "|", 109)
  if (len ([character(len=neg) :: dfr, "q"]) /= 0) stop 110
  associate (t => [character(len=neg) :: dfr, "q"])
    call chk (t, 0, 2, "|", 111)
  end associate
  ! nonconstant negative length, shorter variable
  call chk ([character(len=neg) :: sh, sh], 0, 2, "|", 112)
  if (len ([character(len=neg) :: sh, sh]) /= 0) stop 113
  associate (t => [character(len=neg) :: sh, sh])
    call chk (t, 0, 2, "|", 114)
  end associate
  ! nonconstant negative length, longer variable
  call chk ([character(len=neg) :: lg, sh], 0, 2, "|", 115)
  if (len ([character(len=neg) :: lg, sh]) /= 0) stop 116
  associate (t => [character(len=neg) :: lg, sh])
    call chk (t, 0, 2, "|", 117)
  end associate
  ! nonconstant negative length, function result
  call chk ([character(len=neg) :: twice (dfr), "q"], 0, 2, "|", 118)
  if (len ([character(len=neg) :: twice (dfr), "q"]) /= 0) stop 119
  associate (t => [character(len=neg) :: twice (dfr), "q"])
    call chk (t, 0, 2, "|", 120)
  end associate
  ! nonconstant negative length, nested constructor
  call chk ([character(len=neg) :: ["ab", "cd"], "e"], 0, 3, "||", 121)
  if (len ([character(len=neg) :: ["ab", "cd"], "e"]) /= 0) stop 122
  associate (t => [character(len=neg) :: ["ab", "cd"], "e"])
    call chk (t, 0, 3, "||", 123)
  end associate
  ! nonconstant negative length, implied-do
  call chk ([character(len=neg) :: (repeat ("w", i), i = 1, 3)], 0, 3, "||", 124)
  if (len ([character(len=neg) :: (repeat ("w", i), i = 1, 3)]) /= 0) stop 125
  associate (t => [character(len=neg) :: (repeat ("w", i), i = 1, 3)])
    call chk (t, 0, 3, "||", 126)
  end associate

  deallocate (dfr)

contains

  function twice (s)
    character(len=*), intent(in) :: s
    character(len=2*len(s)) :: twice
    twice = s // s
  end function twice

  subroutine chk (a, n, m, expect, code)
    character(len=*), intent(in) :: a(:), expect
    integer, intent(in) :: n, m, code
    character(len=:), allocatable :: got
    integer :: k
    if (len (a) /= n) stop code
    if (size (a) /= m) stop code
    got = ""
    do k = 1, m
      if (k > 1) got = got // "|"
      got = got // trim (a(k))
    end do
    if (got /= expect) stop code
  end subroutine chk

end program array_constructor_typespec_2
