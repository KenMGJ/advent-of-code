  100 eof = 64
  120 size = 3
  140 dim x$(size) : dim y$(size) : dim w$(size) : dim h$(size)
  200 open 8,8,8,"test,r,s"
  300 ptr = 1
  310 get#8, a$ :rem ignore #
  320 rem collect but ignore idx
  330 get#8, a$
  340 if a$ = " " goto 370
  350 rem ignore characters for index
  360 goto 330
  370 get#8, a$ :rem ignore @
  380 get#8, a$ :rem ignore <space>
  390 x$(ptr) = ""
  400 get#8, a$
  410 if a$ = "," goto 440
  420 x$(ptr) = x$(ptr) + a$
  430 goto 400
  440 y$(ptr) = ""
  450 get#8, a$
  460 if a$ = ":" goto 490
  470 y$(ptr) = y$(ptr) + a$
  480 goto 450
  490 get#8, a$ :rem ignore <space>
  500 w$(ptr) = ""
  510 get#8, a$
  520 if a$ = "x" goto 550
  530 w$(ptr) = w$(ptr) + a$
  540 goto 510
  550 h$(ptr) = ""
  560 get#8, a$
  570 if asc(a$) = 13 goto 600
  580 h$(ptr) = h$(ptr) + a$
  590 goto 560
  600 if status = eof goto 630
  610 ptr = ptr + 1
  620 goto 310
  630 close 8
  640 for i = 1 to size
  650 print x$(i) + " " + y$(i) + " " + w$(i) + " " + h$(i)
  660 next i
