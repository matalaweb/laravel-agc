# DATABASE/SEEDERS/DATABASESEEDER.agc
# Seed the crew. Three users. Three words each. One has PRO.

                BANK    10
                SETLOC  SEED
                BANK

SEED            CAF     ONE
                TS      USERID          # id 1
                CAF     ONE
                TS      USERPRO         # commander. In the seat. Authorized.
                CAF     TWO
                TS      USERID +3       # id 2, lunar module pilot
                CAF     THREE
                TS      USERID +6       # id 3, stays in orbit, still gets a row
                TC      Q
