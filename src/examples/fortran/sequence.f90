program sequence
  implicit none
  integer :: index, total

  total = 0
  do index = 1, 11
    total = total + index * index
  end do
  if (total /= 506) stop 1
  print '(a,i0)', 'WROS Fortran sequence sum=', total
end program sequence
