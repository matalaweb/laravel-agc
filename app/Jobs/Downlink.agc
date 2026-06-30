# APP/JOBS/DOWNLINK.agc
# An Executive job. Priority 20 (octal). If there is no core set left, 1202, restart,
# and this job is dropped. It did not matter. Guidance mattered.

                BANK    07
                SETLOC  JOBS
                BANK

DOWNLINK        CAF     PRIO20
                TC      NOVAC           # no VAC area needed; we are not doing vector math
                CADR    SENDWORD
SENDWORD        EXTEND
                WRITE   DNLNK           # channel 034: 51.2 kbps to Honeysuckle Creek
                TC      ENDOFJOB
