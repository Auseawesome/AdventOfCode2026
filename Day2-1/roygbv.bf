>>>>+<<<< Initialise current targeted letter to 1
+ Set continue flag
[
, Get input


>+++++++[->++++<]>[-<<---->>]<<-- First cell is now 0 if red input
>>>+<<< Add 1 to current letter

[+++>>>+<<< Else check for orange
[---------->>>+<<< Else check for yellow
[++++++++++++++++++>>>+<<< Else check for green
[+++++>>>+<<< Else check for blue
[-------------------->>>+<<< Else check for violet
[[+]>>>------<<< Otherwise set current input to invalid 0
]]]]]]

>>> [-<+<+>>] << [->>+<<]

> [[-]<+>] < Set continue flag if valid input
[->> If valid letter run stepping code
    >+ Increment targeted letter by 1

    >>+ Set move overflow flag
    [
    ->>> Go to moves counter
    >+<[>-]>[- <+> >]<< If 0 initialise with 1
    This offset by one means digits 0 to 9 are stored as 1 to 10 to allow the number to be easily traversed

    + Increment moves counter

    ----------->+<[>-]>[- <----------> + >]<<+++++++++++ If targeted letter hits 11 take away 10 and set overflow
    >
    ]
    <[<<<<]< Goes back to start of number taking final one off


    ------->+<[>-]>[- <------> >]<<+++++++ If targeted letter hits 7 take away 6

    < [-<+<+>>] Copy current input twice
    > [->+>+<<] Copy targeted letter twice
    > [-<<<->>>] Subtract targeted letter from current input
    > [-<<+>>] Move targeted letter back to correct position
    <<<<< [->>+<<] Move current letter back to correct position
    > [[-]<+>] < If difference is not zero continue stepping
]
>> [-<<<+>>>] <<< Clear current input and reset to start
]
>>>>>>>>> Traverse to start of count
[>>>>]<<<< Traverse to end of count
[>++++++[-<++++++++>]<-. <<<<] Add 47 to each number for printing and print