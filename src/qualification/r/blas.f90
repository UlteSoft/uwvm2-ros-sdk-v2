! Exercise the Fortran ABI used by the embedded GNU R evaluator.
module blas_callback
    implicit none
    integer :: error_count, argument
end module

program r_blas
    use blas_callback, only: error_count, argument
    use, intrinsic :: iso_fortran_env, only: real64
    implicit none
    real(real64) :: a(2, 2), b(2, 2), c(2, 2), x(4), y(4)
    complex(real64) :: z(2), conjugated
    complex(real64), external :: zdotc

    error_count = 0
    argument = 0
    a = reshape([1d0, 2d0, 3d0, 4d0], shape(a))
    b = reshape([2d0, 0d0, 1d0, 3d0], shape(b))
    c = 0d0
    call dgemm('N', 'N', 2, 2, 2, 1d0, a, 2, b, 2, 0d0, c, 2)
    if (any(c /= reshape([2d0, 4d0, 10d0, 14d0], shape(c)))) stop 1
    x = [1d0, 2d0, 3d0, 4d0]
    y = [10d0, 20d0, 30d0, 40d0]
    call daxpy(2, 3d0, x, -2, y, 2)
    if (any(y /= [19d0, 20d0, 33d0, 40d0])) stop 2
    z = [cmplx(1d0, 2d0, real64), cmplx(-2d0, 3d0, real64)]
    conjugated = zdotc(2, z, 1, z, 1)
    if (conjugated /= cmplx(18d0, 0d0, real64)) stop 3
    call dgemm('N', 'N', 2, 2, 2, 1d0, a, 1, b, 2, 0d0, c, 2)
    if (error_count /= 1 .or. argument /= 8) stop 4
    print '(a)', 'GNU R BLAS: dgemm=2,4,10,14 daxpy=19,20,33,40 zdotc=18 xerbla=8'
end program

! GNU R supplies XERBLA from the evaluator. This standalone caller records
! the provider's error report so the argument number can be checked.
subroutine xerbla(name, info)
    use blas_callback, only: error_count, argument
    implicit none
    character(len=*), intent(in) :: name
    integer, intent(in) :: info
    if (name /= 'DGEMM ') stop 5
    error_count = error_count + 1
    argument = info
end subroutine
