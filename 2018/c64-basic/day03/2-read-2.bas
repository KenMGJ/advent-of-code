   10 eof = 64
  100 open 8,8,8,"test,r,s"
  110 if status = eof goto 1000
  130 get#8,a$
  140 if a$ <> "#" goto 1000
  150 b$ = ""
  160 get#8, a$
  170 if a$ = " " goto 200
  180 b$ = b$ + a$
  190 goto 160
  200 get#8,a$ :rem ignore @
  210 get#8,a$ :rem ignore <space>
  220 c$ = ""
  230 get#8, a$
  240 if a$ = "," goto 270
  250 c$ = c$ + a$
  260 goto 230
  270 d$ = ""
  280 get#8, a$
  290 if a$ = ":" goto 320
  300 d$ = d$ + a$
  310 goto 280
  320 get#8, a$ :rem skip <space>
  330 e$ = ""
  340 get#8, a$
  350 if a$ = "x" goto 390
  360 e$ = e$ + a$
  370 goto 340
  380 f$ = ""
  390 get#8, a$
  400 if asc(a$) = 13 goto 430
  410 f$ = f$ + a$
  420 goto 390
  430 print b$
  431 print c$
  432 print d$
  434 print e$
  435 print f$
  440 goto 110
 1000 close 8
