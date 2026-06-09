# APP/MODELS/USER.agc
# An Erasable model. Three words. Choose them carefully.

                SETLOC  EBANK3
                EBANK=  USERID

USERID          ERASE                   # id        (15 bits, one parity)
USERNAME        ERASE                   # name      (octal. All names are octal.)
USERPRO         ERASE                   # authorized: 1 if in the seat

# Relationships are eager. Everything is already in memory.
# There is nowhere else for it to be.
USERMAX         EQUALS  1252            # 682 users, in octal, and then memory is full
