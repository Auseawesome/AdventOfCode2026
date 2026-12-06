program grid
  use stdlib_io, only: open, get_line
  implicit none

  integer :: connections(4, 5000)

  integer :: grid_size
  integer :: grid_width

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
          do j = 1, 4
            if (connections(j, start_num) == 0) then
              connections(j, start_num) = list(i)
              exit
            end if
          end do
          do j = 1, 4
            if (connections(j, list(i)) == 0) then
              connections(j, list(i)) = start_num
              exit
            end if
          end do
        end do

        deallocate(list)
      end block connecting

      call get_line(file, line, stat)
    end do

    close(file)
  end block file_handling

  size_calc: block
    integer :: i

    do i = 1, 2000
      if (connections(1, i) == 0) then
        grid_size = i
        grid_width = int(sqrt(real(grid_size)))
        exit
      end if
    end do
  end block size_calc

  grid_navigation: block
    integer :: light, i, j, k, x, y, grid(grid_width, grid_width)

    grid(:, :) = 0

    ! Find first light with only 2 connections
    do i = 1, grid_size
      if (connections(3,i) == 0) then
        grid(1, 1) = i ! Place at first grid square
        grid(2, 1) = connections(1, i) ! Place its first connection at the second grid square
        grid(1, 2) = connections(2, i) ! Place other connection at third grid square
        exit
      end if
    end do

    ! Iterate through all grid squares diagonally
    x = 3
    y = 1
    do i = 4, grid_size
      ! If at the start of a diagonal, find first non-used connection of next light and place it there
      ! This light should be an edge light, so it shouldn't have 4 connections
      if (y == 1) then
        do j = 1, 4
          light = connections(j, grid(x-1, y))
          if (light /= grid(x-2, y) .and. connections(4, light) == 0) then
            grid(x, y) = light
            exit
          end if
        end do
      else if (x == 1) then
        do j = 1, 4
          light = connections(j, grid(x, y-1))
          if (light /= grid(x, y-2) .and. connections(4, light) == 0) then
            grid(x, y) = light
            exit
          end if
        end do
      else
        check_connected_twice: do j = 1, 4
          light = connections(j, grid(x, y-1))
          if (light == grid(x-1, y-1)) then
            cycle check_connected_twice
          end if
          do k = 1, 4
            if (light == connections(k, grid(x-1, y))) then
              grid(x, y) = light
              exit check_connected_twice
            end if
          end do
        end do check_connected_twice
      end if

      ! Move to next square in diagonal
      if (y == grid_width) then
        y = x + 1
        x = grid_width
      else if (x == 1) then
        x = y + 1
        y = 1
      else
        x = x - 1
        y = y + 1
      end if
    end do
    
    write(*,*) grid(grid_width/2 + 1, grid_width/2 + 1)
  end block grid_navigation

end program grid