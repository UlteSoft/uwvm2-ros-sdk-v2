module thread_command_api
  use, intrinsic :: iso_c_binding
  implicit none

  type, bind(c) :: job
    integer(c_int) :: count, total
  end type

  interface
    function pthread_create(thread, attributes, worker, argument) result(status) bind(c)
      import :: c_ptr, c_funptr, c_int
      type(c_ptr), intent(out) :: thread
      type(c_ptr), value :: attributes, argument
      type(c_funptr), value :: worker
      integer(c_int) :: status
    end function

    function pthread_join(thread, result_slot) result(status) bind(c)
      import :: c_ptr, c_int
      type(c_ptr), value :: thread, result_slot
      integer(c_int) :: status
    end function
  end interface

contains

  function sum_on_worker(argument) result(status) bind(c)
    type(c_ptr), value :: argument
    type(c_ptr) :: status
    type(job), pointer :: work
    integer(c_int), allocatable :: squares(:)
    integer(c_int) :: i
    integer :: error

    call c_f_pointer(argument, work)
    allocate(squares(work%count), stat=error)
    if (error == 0) then
      do i = 1, work%count
        squares(i) = i * i
      end do
      work%total = sum(squares)
    end if
    status = c_null_ptr
  end function
end module

program thread_command
  use thread_command_api
  implicit none
  type(job), target :: work
  type(c_ptr) :: thread

  work = job(4, 0)
  if (pthread_create(thread, c_null_ptr, c_funloc(sum_on_worker), c_loc(work)) /= 0) stop 1
  if (pthread_join(thread, c_null_ptr) /= 0) stop 2
  if (work%total /= 30) stop 3
  print '(a,i0)', 'fortran thread sum=', work%total
end program
