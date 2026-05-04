# PUBLIC/INDEX.agc
# The front controller. Every request enters here, 2.6 seconds after it was sent.

                BANK    03
                SETLOC  INDEX
                BANK

INDEX           TC      BOOT            # bootstrap/app.agc
                EXTEND
                READ    UPLINK          # channel 013 bit 4: the dish is pointed at us
                TC      KERNEL          # app/Http/Kernel.agc
                TC      DOWNLINK        # 51.2 kbps. Houston reads it aloud.
                TC      ENDOFJOB
