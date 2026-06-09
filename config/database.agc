# CONFIG/DATABASE.agc
DBDRIVER        OCT     00001           # 1 = erasable
DBWORDS         OCT     04000           # 2048 words, total
DBPERROW        OCT     00003           # 3 words per model
DBMAXROW        OCT     01252           # 682 rows, then memory is full
# Soft deletes: everything in erasable memory is soft. It is gone at power-off.
