function fortran_worker(count) result(total) bind(c)
  use, intrinsic :: iso_c_binding, only: c_int
  implicit none
  integer(c_int), value :: count
  integer(c_int) :: total, i, status
  integer(c_int), allocatable :: values(:)

  allocate(values(count), stat=status)
  if (status /= 0) then
    total = -100
    return
  end if
  do i = 1, count
    values(i) = i*i
  end do
  total = sum(values)
  deallocate(values, stat=status)
  if (status /= 0) total = -101
end function

program worker
  use, intrinsic :: iso_c_binding, only: c_int
  implicit none
  interface
    function run_fortran_worker(count) result(total) bind(c)
      import c_int
      integer(c_int), value :: count
      integer(c_int) :: total
    end function
  end interface
  integer(c_int) :: total

  total = run_fortran_worker(4_c_int)
  if (total /= 30_c_int) stop 1
  print '(A,I0)', 'fortran thread sum=', total
end program worker
