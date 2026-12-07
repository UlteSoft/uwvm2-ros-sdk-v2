program file_smoke
  implicit none
  integer :: unit, status, value
  open (newunit=unit, status='scratch', action='readwrite', iostat=status)
  if (status /= 0) then
    print '(A,I0)', 'open status=', status
    stop 1
  end if
  write (unit, '(I0)', iostat=status) 72
  if (status /= 0) stop 2
  rewind (unit, iostat=status)
  if (status /= 0) stop 3
  read (unit, *, iostat=status) value
  if (status /= 0 .or. value /= 72) stop 4
  close (unit, iostat=status)
  if (status /= 0) stop 5
  print '(A,I0)', 'fortran scratch=', value
end program file_smoke
