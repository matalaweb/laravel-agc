# HELLO_HOUSTON.agc
#
# Real Block II AGC assembly. Assemble with yaYUL and run under yaAGC with a DSKY,
# both from the Virtual AGC project (https://www.ibiblio.org/apollo/).
#
# It writes +00001 to R1 by driving the DSKY relays on channel 010 directly,
# one relay row per word. Real hardware wants about 20 ms between rows for the
# relays to settle. yaAGC does not mind.
#
# Then it loops. A program that never touches NEWJOB is caught by the Night
# Watchman, which restarts the computer in about a second. The digits stay lit.
# This is the whole framework in eleven instructions, and it is the deploy loop.

                BANK    30
                SETLOC  HELLO
                BANK

                COUNT*  $$/HELLO

HELLO           CAF     ROW8            # blank, R1D1 = 0
                EXTEND
                WRITE   DSKY
                CAF     ROW7            # +, R1D2 = 0, R1D3 = 0
                EXTEND
                WRITE   DSKY
                CAF     ROW6            # R1D4 = 0, R1D5 = 1
                EXTEND
                WRITE   DSKY

DONE            TC      DONE            # there is nothing else to do. There never was.

# Channel 010 relay words. Bits 15-12 select the relay row, bit 11 is the sign,
# bits 10-6 and 5-1 are the two digits, in the DSKY's own five-bit digit code.
ROW8            OCT     40025           # row 8:  (blank) 0
ROW7            OCT     37265           # row 7:  + 0 0
ROW6            OCT     31243           # row 6:    0 1

DSKY            EQUALS  10              # channel 010, DSKY relays
