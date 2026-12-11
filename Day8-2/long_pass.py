import math


seed = "" # Read string from file here

extended_seed = "" # Extend seed to 100 characters or so here

# 12345678
# 123456781
# 12345678132
# 12345678132543
# 123456781325437654
# 12345678132543765418765
# 12345678132543765418765231876
# 123456781325437654187652318764523187

desired_start = 0  # Read start from file here
pass_length = 0 # Read length from file here

desired_length = desired_start+pass_length

seed_length = len(seed)
length_past_seed = desired_length - seed_length

# Extension length is a triangle number

num_extensions_needed = math.sqrt(2 * length_past_seed + 0.25) - 0.5

# Highest length read from for an extension is 2e - 1
# 1 -> 1
# 2 -> 3, 2
# 3 -> 5, 4, 3
# 4 -> 7, 6, 5, 4

def read_characters(start, end):
    if end > 100:
        pass # Code here for calculating num extensions needed

        # highest_index = extensions_needed*2 - 2
        # lowest_index = highest_index + end - start

        # return ##reverse## read_characters(lowest_index, highest_index)
    
    # Code here for directly reading from extended seed
