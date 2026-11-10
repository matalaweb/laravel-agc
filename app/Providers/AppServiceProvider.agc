# APP/PROVIDERS/APPSERVICEPROVIDER.agc
# Everything is provided at launch. There is no deferred loading because there is no later.

                BANK    06
                SETLOC  PROVIDERS
                BANK

PROVIDERS       TC      ERASABLE        # the ORM
                TC      PINBALL         # the view layer, 21 digits
                TC      EXECUTIVE       # 7 core sets, 5 VAC areas
                TC      Q
