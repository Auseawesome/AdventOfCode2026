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