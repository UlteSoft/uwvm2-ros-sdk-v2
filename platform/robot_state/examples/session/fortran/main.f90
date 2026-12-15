function state_main() bind(c, name="state_main") result(code)
  use iso_c_binding
  use wros_guest
  implicit none
  integer(c_int32_t) :: status, code
  code = 1
  do
    status = connect(int(z'ED884FFB', c_int32_t), 8192)
    if (status /= 11) exit
  end do
  if (status /= 0) return
  do
    status = poll()
    if (status /= 11) exit
  end do
  if (status == 0 .and. size() > 0 .and. byte_at(0) == 87 .and. read(0,0,0) == 2.0_c_double) code = 0
  do
    status = disconnect()
    if (status /= 11) exit
  end do
  if (status /= 0 .or. size() /= 0) code = 1
end function
