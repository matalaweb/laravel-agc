# BOOTSTRAP/APP.agc
# Boots the application into 2,048 words of erasable memory and leaves one for you.

                BANK    02
                SETLOC  BOOT
                BANK

BOOT            CAF     ZERO
                TS      NEWJOB          # keep the Night Watchman happy. For now.
                TC      PROVIDERS       # AppServiceProvider: everything is provided at launch
                TC      ROUTES          # routes/web.agc
                TC      WAITLIST        # 10 ms tick, forever
                TCF     P00             # idle. Serving nothing. The recommended program.
