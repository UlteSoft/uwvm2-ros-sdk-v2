program smoke
  use, intrinsic :: iso_fortran_env, only: real64, int64
  implicit none
  real(real64), allocatable :: x(:), y(:)
  real(real64) :: dot, decoded
  integer :: i, n, status
  integer(int64) :: count, rate
  character(16) :: encoded

  n = 4
  if (command_argument_count() > 0) n = 6
  allocate(x(n), y(n), stat=status)
  if (status /= 0) stop 1
  do i = 1, n
    x(i) = real(i, real64)
    y(i) = sqrt(real(i*i, real64))
  end do
  dot = dot_product(x, y)
  if (n /= 4 .or. abs(dot - 30.0_real64) > 1.0e-12_real64) stop 2
  if (abs(sum(x) - 10.0_real64) > 1.0e-12_real64) stop 3
  call system_clock(count, rate)
  if (count < 0 .or. rate <= 0) stop 4
  deallocate(x, y, stat=status)
  if (status /= 0 .or. allocated(x) .or. allocated(y)) stop 5
  write (encoded, '(F4.1)', iostat=status) dot
  if (status /= 0) stop 6
  read (encoded, *, iostat=status) decoded
  if (status /= 0 .or. decoded /= dot) stop 7
  print '(A,I0,A,F4.1)', 'fortran n=', n, ' dot=', dot
end program smoke
