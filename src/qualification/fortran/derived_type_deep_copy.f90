program derived_type_deep_copy
  use, intrinsic :: iso_fortran_env, only: int64, real64
  implicit none
  type :: record
    real(real64) :: weight
    integer(int64), allocatable :: parts(:)
  end type
  real(real64), parameter :: angle = atan(1.0_real64) * 4.0_real64
  type(record), allocatable :: given(:), copy(:)
  integer :: rc

  allocate(given(-1:0), stat=rc)
  if (rc /= 0) stop 1
  given(-1)%weight = angle
  given(-1)%parts = [777777777777_int64, -777777777700_int64]
  given(0)%weight = 3.75_real64
  given(0)%parts = [41_int64]

  allocate(copy, source=given, stat=rc)
  if (rc /= 0 .or. lbound(copy, 1) /= -1 .or. ubound(copy, 1) /= 0) stop 2
  if (abs(copy(-1)%weight - angle) > 1.0e-14_real64) stop 3
  given(-1)%parts(1) = 0
  if (sum(copy(-1)%parts) /= 77_int64 .or. sum(copy(0)%parts) /= 41_int64) stop 4
  if (copy(0)%weight /= 3.75_real64) stop 5
  deallocate(given, copy, stat=rc)
  if (rc /= 0) stop 6
  print '(a)', 'Fortran deep copy 77/41'
end program
