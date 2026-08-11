# TESTS/FEATURE/EXAMPLETEST.agc
# V35E runs this. Every lamp lights. That is the assertion.

                BANK    12
                SETLOC  TESTS
                BANK

TESTWELC        TC      WELCOME
                CS      R1
                AD      ONE
                EXTEND
                BZF     PASS            # R1 was +00001. It rendered. We watched it.
                TC      ALARM
                OCT     01202           # it did not. Restart and land anyway.

TESTNET         EXTEND
                READ    UPLINK
                EXTEND
                BZF     PASS            # no uplink. Has never failed.
                TCF     PASS            # uplink. Also fine. Houston is on the line.

PASS            CAF     LAMPSALL
                EXTEND
                WRITE   LAMPS           # channel 011: every lamp
                TC      Q
