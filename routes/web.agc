# ROUTES/WEB.agc
# Routes are jumps. GET is a TCF. POST is a TC with a return address, because something will go wrong.

                BANK    11
                SETLOC  ROUTES
                BANK

ROUTES          CAF     ROOT            # GET /
                TC      ROUTE
                TCF     WELCOME         # resolved by Houston

                CAF     UP              # GET /up
                TC      ROUTE
                TCF     HEALTH

HEALTH          CAF     ONE
                TS      R1              # +00001 means OK. There is no other status code.
                TC      ENDOFJOB

ROOT            OCT     00000
UP              OCT     00001
