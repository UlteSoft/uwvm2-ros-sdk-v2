module wros_guest
  use, intrinsic :: iso_c_binding, only: c_int32_t, c_double
  implicit none
  private
  public :: connect, poll, disconnect, read, size, byte_at

  ! Status: 0 = success, 11 = retry exact same operation without blocking,
  ! any other value = error (caller may disconnect).
  ! byte_at returns -1 if unavailable; read returns NaN if unavailable.
  interface
    function connect(profile_id, frame_bytes) &
        bind(c, name="wros_guest_connect") result(status)
      import :: c_int32_t
      implicit none
      integer(c_int32_t), value :: profile_id, frame_bytes
      integer(c_int32_t) :: status
    end function connect

    function poll() bind(c, name="wros_guest_poll") result(status)
      import :: c_int32_t
      implicit none
      integer(c_int32_t) :: status
    end function poll

    function disconnect() bind(c, name="wros_guest_disconnect") result(status)
      import :: c_int32_t
      implicit none
      integer(c_int32_t) :: status
    end function disconnect

    function read(field_id, index, byte_index) &
        bind(c, name="wros_guest_read") result(val)
      import :: c_int32_t, c_double
      implicit none
      integer(c_int32_t), value :: field_id, index, byte_index
      real(c_double) :: val
    end function read

    function size() bind(c, name="wros_guest_size") result(n)
      import :: c_int32_t
      implicit none
      integer(c_int32_t) :: n
    end function size

    function byte_at(index) bind(c, name="wros_guest_byte") result(b)
      import :: c_int32_t
      implicit none
      integer(c_int32_t), value :: index
      integer(c_int32_t) :: b
    end function byte_at
  end interface
end module wros_guest
