# APP/HTTP/KERNEL.agc
# Middleware. Each one is a TC with a return address, because something will go wrong.

                BANK    04
                SETLOC  KERNEL
                BANK

KERNEL          TC      TRIMSTACK       # TrimStrings: there are no strings. Fast.
                TC      VERIFYCSRF      # VerifyCsrfToken: the token is the astronaut
                TC      THROTTLE        # 7 core sets. The 8th request is a 1202.
                TC      ROUTE
                TC      Q
