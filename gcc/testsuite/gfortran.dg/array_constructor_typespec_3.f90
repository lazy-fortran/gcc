! { dg-do run }
! PR fortran/85547
! A character array constructor with a type-spec has elements of the
! type-spec length, also when that length is not constant, zero or
! negative.  Used in assignment to an allocatable, in concatenation and in
! TRANSPOSE (RESHAPE ()).

program array_constructor_typespec_3
  implicit none
  character(:), allocatable :: dfr, v(:)
  character(len=3) :: sh = "abc"
  character(len=12) :: lg = "abcdefghijkl"
  integer :: n = 8, z = 0, neg = -2, i

  dfr = "xyz"
  ! constant length, literals
  v = [character(len=8) :: "ab", "cde"]
  call chk (v, 8, 2, "ab|cde", 1)
  call chk ([character(len=8) :: "ab", "cde"] // "]", 9, 2, "ab      ]|cde     ]", 2)
  call chk2 (transpose (reshape ([character(len=8) :: "ab", "cde"], [1, 2])), 8, 2, "ab|cde", 3)
  ! constant length, deferred-length variable
  v = [character(len=8) :: dfr, "q"]
  call chk (v, 8, 2, "xyz|q", 4)
  call chk ([character(len=8) :: dfr, "q"] // "]", 9, 2, "xyz     ]|q       ]", 5)
  call chk2 (transpose (reshape ([character(len=8) :: dfr, "q"], [1, 2])), 8, 2, "xyz|q", 6)
  ! constant length, shorter variable
  v = [character(len=8) :: sh, sh]
  call chk (v, 8, 2, "abc|abc", 7)
  call chk ([character(len=8) :: sh, sh] // "]", 9, 2, "abc     ]|abc     ]", 8)
  call chk2 (transpose (reshape ([character(len=8) :: sh, sh], [1, 2])), 8, 2, "abc|abc", 9)
  ! constant length, longer variable
  v = [character(len=8) :: lg, sh]
  call chk (v, 8, 2, "abcdefgh|abc", 10)
  call chk ([character(len=8) :: lg, sh] // "]", 9, 2, "abcdefgh]|abc     ]", 11)
  call chk2 (transpose (reshape ([character(len=8) :: lg, sh], [1, 2])), 8, 2, "abcdefgh|abc", 12)
  ! constant length, function result
  v = [character(len=8) :: twice (dfr), "q"]
  call chk (v, 8, 2, "xyzxyz|q", 13)
  call chk ([character(len=8) :: twice (dfr), "q"] // "]", 9, 2, "xyzxyz  ]|q       ]", 14)
  call chk2 (transpose (reshape ([character(len=8) :: twice (dfr), "q"], [1, 2])), 8, 2, "xyzxyz|q", 15)
  ! constant length, nested constructor
  v = [character(len=8) :: ["ab", "cd"], "e"]
  call chk (v, 8, 3, "ab|cd|e", 16)
  call chk ([character(len=8) :: ["ab", "cd"], "e"] // "]", 9, 3, "ab      ]|cd      ]|e       ]", 17)
  call chk2 (transpose (reshape ([character(len=8) :: ["ab", "cd"], "e"], [1, 3])), 8, 3, "ab|cd|e", 18)
  ! constant length, implied-do
  v = [character(len=8) :: (repeat ("w", i), i = 1, 3)]
  call chk (v, 8, 3, "w|ww|www", 19)
  call chk ([character(len=8) :: (repeat ("w", i), i = 1, 3)] // "]", 9, 3, "w       ]|ww      ]|www     ]", 20)
  call chk2 (transpose (reshape ([character(len=8) :: (repeat ("w", i), i = 1, 3)], [1, 3])), 8, 3, "w|ww|www", 21)
  ! nonconstant length, literals
  v = [character(len=n) :: "ab", "cde"]
  call chk (v, 8, 2, "ab|cde", 22)
  call chk ([character(len=n) :: "ab", "cde"] // "]", 9, 2, "ab      ]|cde     ]", 23)
  call chk2 (transpose (reshape ([character(len=n) :: "ab", "cde"], [1, 2])), 8, 2, "ab|cde", 24)
  ! nonconstant length, deferred-length variable
  v = [character(len=n) :: dfr, "q"]
  call chk (v, 8, 2, "xyz|q", 25)
  call chk ([character(len=n) :: dfr, "q"] // "]", 9, 2, "xyz     ]|q       ]", 26)
  call chk2 (transpose (reshape ([character(len=n) :: dfr, "q"], [1, 2])), 8, 2, "xyz|q", 27)
  ! nonconstant length, shorter variable
  v = [character(len=n) :: sh, sh]
  call chk (v, 8, 2, "abc|abc", 28)
  call chk ([character(len=n) :: sh, sh] // "]", 9, 2, "abc     ]|abc     ]", 29)
  call chk2 (transpose (reshape ([character(len=n) :: sh, sh], [1, 2])), 8, 2, "abc|abc", 30)
  ! nonconstant length, longer variable
  v = [character(len=n) :: lg, sh]
  call chk (v, 8, 2, "abcdefgh|abc", 31)
  call chk ([character(len=n) :: lg, sh] // "]", 9, 2, "abcdefgh]|abc     ]", 32)
  call chk2 (transpose (reshape ([character(len=n) :: lg, sh], [1, 2])), 8, 2, "abcdefgh|abc", 33)
  ! nonconstant length, function result
  v = [character(len=n) :: twice (dfr), "q"]
  call chk (v, 8, 2, "xyzxyz|q", 34)
  call chk ([character(len=n) :: twice (dfr), "q"] // "]", 9, 2, "xyzxyz  ]|q       ]", 35)
  call chk2 (transpose (reshape ([character(len=n) :: twice (dfr), "q"], [1, 2])), 8, 2, "xyzxyz|q", 36)
  ! nonconstant length, nested constructor
  v = [character(len=n) :: ["ab", "cd"], "e"]
  call chk (v, 8, 3, "ab|cd|e", 37)
  call chk ([character(len=n) :: ["ab", "cd"], "e"] // "]", 9, 3, "ab      ]|cd      ]|e       ]", 38)
  call chk2 (transpose (reshape ([character(len=n) :: ["ab", "cd"], "e"], [1, 3])), 8, 3, "ab|cd|e", 39)
  ! nonconstant length, implied-do
  v = [character(len=n) :: (repeat ("w", i), i = 1, 3)]
  call chk (v, 8, 3, "w|ww|www", 40)
  call chk ([character(len=n) :: (repeat ("w", i), i = 1, 3)] // "]", 9, 3, "w       ]|ww      ]|www     ]", 41)
  call chk2 (transpose (reshape ([character(len=n) :: (repeat ("w", i), i = 1, 3)], [1, 3])), 8, 3, "w|ww|www", 42)
  ! zero length, literals
  v = [character(len=0) :: "ab", "cde"]
  call chk (v, 0, 2, "|", 43)
  call chk ([character(len=0) :: "ab", "cde"] // "]", 1, 2, "]|]", 44)
  call chk2 (transpose (reshape ([character(len=0) :: "ab", "cde"], [1, 2])), 0, 2, "|", 45)
  ! zero length, deferred-length variable
  v = [character(len=0) :: dfr, "q"]
  call chk (v, 0, 2, "|", 46)
  call chk ([character(len=0) :: dfr, "q"] // "]", 1, 2, "]|]", 47)
  call chk2 (transpose (reshape ([character(len=0) :: dfr, "q"], [1, 2])), 0, 2, "|", 48)
  ! zero length, shorter variable
  v = [character(len=0) :: sh, sh]
  call chk (v, 0, 2, "|", 49)
  call chk ([character(len=0) :: sh, sh] // "]", 1, 2, "]|]", 50)
  call chk2 (transpose (reshape ([character(len=0) :: sh, sh], [1, 2])), 0, 2, "|", 51)
  ! zero length, longer variable
  v = [character(len=0) :: lg, sh]
  call chk (v, 0, 2, "|", 52)
  call chk ([character(len=0) :: lg, sh] // "]", 1, 2, "]|]", 53)
  call chk2 (transpose (reshape ([character(len=0) :: lg, sh], [1, 2])), 0, 2, "|", 54)
  ! zero length, function result
  v = [character(len=0) :: twice (dfr), "q"]
  call chk (v, 0, 2, "|", 55)
  call chk ([character(len=0) :: twice (dfr), "q"] // "]", 1, 2, "]|]", 56)
  call chk2 (transpose (reshape ([character(len=0) :: twice (dfr), "q"], [1, 2])), 0, 2, "|", 57)
  ! zero length, nested constructor
  v = [character(len=0) :: ["ab", "cd"], "e"]
  call chk (v, 0, 3, "||", 58)
  call chk ([character(len=0) :: ["ab", "cd"], "e"] // "]", 1, 3, "]|]|]", 59)
  call chk2 (transpose (reshape ([character(len=0) :: ["ab", "cd"], "e"], [1, 3])), 0, 3, "||", 60)
  ! zero length, implied-do
  v = [character(len=0) :: (repeat ("w", i), i = 1, 3)]
  call chk (v, 0, 3, "||", 61)
  call chk ([character(len=0) :: (repeat ("w", i), i = 1, 3)] // "]", 1, 3, "]|]|]", 62)
  call chk2 (transpose (reshape ([character(len=0) :: (repeat ("w", i), i = 1, 3)], [1, 3])), 0, 3, "||", 63)
  ! nonconstant zero length, literals
  v = [character(len=z) :: "ab", "cde"]
  call chk (v, 0, 2, "|", 64)
  call chk ([character(len=z) :: "ab", "cde"] // "]", 1, 2, "]|]", 65)
  call chk2 (transpose (reshape ([character(len=z) :: "ab", "cde"], [1, 2])), 0, 2, "|", 66)
  ! nonconstant zero length, deferred-length variable
  v = [character(len=z) :: dfr, "q"]
  call chk (v, 0, 2, "|", 67)
  call chk ([character(len=z) :: dfr, "q"] // "]", 1, 2, "]|]", 68)
  call chk2 (transpose (reshape ([character(len=z) :: dfr, "q"], [1, 2])), 0, 2, "|", 69)
  ! nonconstant zero length, shorter variable
  v = [character(len=z) :: sh, sh]
  call chk (v, 0, 2, "|", 70)
  call chk ([character(len=z) :: sh, sh] // "]", 1, 2, "]|]", 71)
  call chk2 (transpose (reshape ([character(len=z) :: sh, sh], [1, 2])), 0, 2, "|", 72)
  ! nonconstant zero length, longer variable
  v = [character(len=z) :: lg, sh]
  call chk (v, 0, 2, "|", 73)
  call chk ([character(len=z) :: lg, sh] // "]", 1, 2, "]|]", 74)
  call chk2 (transpose (reshape ([character(len=z) :: lg, sh], [1, 2])), 0, 2, "|", 75)
  ! nonconstant zero length, function result
  v = [character(len=z) :: twice (dfr), "q"]
  call chk (v, 0, 2, "|", 76)
  call chk ([character(len=z) :: twice (dfr), "q"] // "]", 1, 2, "]|]", 77)
  call chk2 (transpose (reshape ([character(len=z) :: twice (dfr), "q"], [1, 2])), 0, 2, "|", 78)
  ! nonconstant zero length, nested constructor
  v = [character(len=z) :: ["ab", "cd"], "e"]
  call chk (v, 0, 3, "||", 79)
  call chk ([character(len=z) :: ["ab", "cd"], "e"] // "]", 1, 3, "]|]|]", 80)
  call chk2 (transpose (reshape ([character(len=z) :: ["ab", "cd"], "e"], [1, 3])), 0, 3, "||", 81)
  ! nonconstant zero length, implied-do
  v = [character(len=z) :: (repeat ("w", i), i = 1, 3)]
  call chk (v, 0, 3, "||", 82)
  call chk ([character(len=z) :: (repeat ("w", i), i = 1, 3)] // "]", 1, 3, "]|]|]", 83)
  call chk2 (transpose (reshape ([character(len=z) :: (repeat ("w", i), i = 1, 3)], [1, 3])), 0, 3, "||", 84)
  ! negative length, literals
  v = [character(len=-2) :: "ab", "cde"]
  call chk (v, 0, 2, "|", 85)
  call chk ([character(len=-2) :: "ab", "cde"] // "]", 1, 2, "]|]", 86)
  call chk2 (transpose (reshape ([character(len=-2) :: "ab", "cde"], [1, 2])), 0, 2, "|", 87)
  ! negative length, deferred-length variable
  v = [character(len=-2) :: dfr, "q"]
  call chk (v, 0, 2, "|", 88)
  call chk ([character(len=-2) :: dfr, "q"] // "]", 1, 2, "]|]", 89)
  call chk2 (transpose (reshape ([character(len=-2) :: dfr, "q"], [1, 2])), 0, 2, "|", 90)
  ! negative length, shorter variable
  v = [character(len=-2) :: sh, sh]
  call chk (v, 0, 2, "|", 91)
  call chk ([character(len=-2) :: sh, sh] // "]", 1, 2, "]|]", 92)
  call chk2 (transpose (reshape ([character(len=-2) :: sh, sh], [1, 2])), 0, 2, "|", 93)
  ! negative length, longer variable
  v = [character(len=-2) :: lg, sh]
  call chk (v, 0, 2, "|", 94)
  call chk ([character(len=-2) :: lg, sh] // "]", 1, 2, "]|]", 95)
  call chk2 (transpose (reshape ([character(len=-2) :: lg, sh], [1, 2])), 0, 2, "|", 96)
  ! negative length, function result
  v = [character(len=-2) :: twice (dfr), "q"]
  call chk (v, 0, 2, "|", 97)
  call chk ([character(len=-2) :: twice (dfr), "q"] // "]", 1, 2, "]|]", 98)
  call chk2 (transpose (reshape ([character(len=-2) :: twice (dfr), "q"], [1, 2])), 0, 2, "|", 99)
  ! negative length, nested constructor
  v = [character(len=-2) :: ["ab", "cd"], "e"]
  call chk (v, 0, 3, "||", 100)
  call chk ([character(len=-2) :: ["ab", "cd"], "e"] // "]", 1, 3, "]|]|]", 101)
  call chk2 (transpose (reshape ([character(len=-2) :: ["ab", "cd"], "e"], [1, 3])), 0, 3, "||", 102)
  ! negative length, implied-do
  v = [character(len=-2) :: (repeat ("w", i), i = 1, 3)]
  call chk (v, 0, 3, "||", 103)
  call chk ([character(len=-2) :: (repeat ("w", i), i = 1, 3)] // "]", 1, 3, "]|]|]", 104)
  call chk2 (transpose (reshape ([character(len=-2) :: (repeat ("w", i), i = 1, 3)], [1, 3])), 0, 3, "||", 105)
  ! nonconstant negative length, literals
  v = [character(len=neg) :: "ab", "cde"]
  call chk (v, 0, 2, "|", 106)
  call chk ([character(len=neg) :: "ab", "cde"] // "]", 1, 2, "]|]", 107)
  call chk2 (transpose (reshape ([character(len=neg) :: "ab", "cde"], [1, 2])), 0, 2, "|", 108)
  ! nonconstant negative length, deferred-length variable
  v = [character(len=neg) :: dfr, "q"]
  call chk (v, 0, 2, "|", 109)
  call chk ([character(len=neg) :: dfr, "q"] // "]", 1, 2, "]|]", 110)
  call chk2 (transpose (reshape ([character(len=neg) :: dfr, "q"], [1, 2])), 0, 2, "|", 111)
  ! nonconstant negative length, shorter variable
  v = [character(len=neg) :: sh, sh]
  call chk (v, 0, 2, "|", 112)
  call chk ([character(len=neg) :: sh, sh] // "]", 1, 2, "]|]", 113)
  call chk2 (transpose (reshape ([character(len=neg) :: sh, sh], [1, 2])), 0, 2, "|", 114)
  ! nonconstant negative length, longer variable
  v = [character(len=neg) :: lg, sh]
  call chk (v, 0, 2, "|", 115)
  call chk ([character(len=neg) :: lg, sh] // "]", 1, 2, "]|]", 116)
  call chk2 (transpose (reshape ([character(len=neg) :: lg, sh], [1, 2])), 0, 2, "|", 117)
  ! nonconstant negative length, function result
  v = [character(len=neg) :: twice (dfr), "q"]
  call chk (v, 0, 2, "|", 118)
  call chk ([character(len=neg) :: twice (dfr), "q"] // "]", 1, 2, "]|]", 119)
  call chk2 (transpose (reshape ([character(len=neg) :: twice (dfr), "q"], [1, 2])), 0, 2, "|", 120)
  ! nonconstant negative length, nested constructor
  v = [character(len=neg) :: ["ab", "cd"], "e"]
  call chk (v, 0, 3, "||", 121)
  call chk ([character(len=neg) :: ["ab", "cd"], "e"] // "]", 1, 3, "]|]|]", 122)
  call chk2 (transpose (reshape ([character(len=neg) :: ["ab", "cd"], "e"], [1, 3])), 0, 3, "||", 123)
  ! nonconstant negative length, implied-do
  v = [character(len=neg) :: (repeat ("w", i), i = 1, 3)]
  call chk (v, 0, 3, "||", 124)
  call chk ([character(len=neg) :: (repeat ("w", i), i = 1, 3)] // "]", 1, 3, "]|]|]", 125)
  call chk2 (transpose (reshape ([character(len=neg) :: (repeat ("w", i), i = 1, 3)], [1, 3])), 0, 3, "||", 126)

  deallocate (dfr, v)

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

  subroutine chk2 (a, n, m, expect, code)
    character(len=*), intent(in) :: a(:,:), expect
    integer, intent(in) :: n, m, code
    if (size (a, 1) /= m .or. size (a, 2) /= 1) stop code
    call chk (a(:,1), n, m, expect, code)
  end subroutine chk2

end program array_constructor_typespec_3
