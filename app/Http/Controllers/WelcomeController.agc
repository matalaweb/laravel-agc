# APP/HTTP/CONTROLLERS/WELCOMECONTROLLER.agc

                BANK    05
                SETLOC  WELCOME
                BANK

WELCOME         CAF     V06N01          # Pinball: display noun 01 in R1 R2 R3
                TC      PINBALL
                CADR    WELCVIEW        # resources/pinball/welcome.pinball.agc
                TC      ENDOFJOB        # 200 OK is +00001 in R1. There is no other status code.
