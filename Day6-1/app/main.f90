program grid
  use stdlib_io, only: open, get_line
  use :: fifo_queue
  use, intrinsic :: iso_c_binding
  implicit none

  integer :: connections(4, 2000)

  integer :: grid_size
  integer :: grid_width

  grid_size = 0
  connections(:,:) = 0

  file_handling: block
    character(len=:), allocatable :: line
    integer :: file, stat

    integer :: start_i, start_num
    character(len=4) :: read_fmt

    file = open("data.txt", 'r')

    call get_line(file, line, stat)
    do while (stat == 0)
      start_i = index(line, '-')

      write (read_fmt, "(a2, i1, a1)") "(i", start_i-1, ")"
      read (line, read_fmt) start_num

      connecting: block
        integer, allocatable :: list(:)
        character(len=len(line)-start_i) :: list_str

        integer :: i, j, sep_n

        list_str = line(start_i+1:len(line))

        sep_n = 0
        do i = 1, len(list_str)
          if (list_str(i:i)==',') then
            sep_n = sep_n + 1
          end if
        end do
        
        allocate(list(sep_n+1))
        read(list_str,*) list

        do i = 1, size(list)
          do j = 1, 5
            if (connections(j, start_num) == 0) then
              connections(j, start_num) = list(i)
              exit
            end if
          end do
          do j = 1, 5
            if (connections(j, list(i)) == 0) then
              connections(j, list(i)) = start_num
              exit
            end if
          end do
        end do

        deallocate(list)
      end block connecting

      call get_line(file, line, stat)
      grid_size = grid_size + 1
    end do

    close(file)
  end block file_handling

  grid_width = int(sqrt(real(grid_size)))

  grid_navigation: block
    type(fifo) :: queue
    integer(c_int) :: queue_i
    type(c_ptr) :: raw_c_ptr
    integer(c_int), pointer :: retrieved

    integer :: i, grid(grid_width, grid_width)

    do i = 1, grid_size
      
    end do
  end block grid_navigation

end program grid