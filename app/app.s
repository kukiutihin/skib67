
main:
  mov       r0      512
  mov       [0]     r0
  mov       r0      256
  mov       [8]     r0
  mov       r0      90
  mov       [16]    r0
  mov       r0      30
  mov       [24]    r0
  mov       r0      10
  mov       [32]    r0
  mov       r0      10
  mul       r0      r0      8
  alc       r0      r0
  mov       r1      0
  mov       r2      4
  mul       r1      r1      8
  add       r1      r0      r1
  st        r1      r2
  mov       r1      1
  mov       r2      1444665
  mul       r1      r1      8
  add       r1      r0      r1
  st        r1      r2
  mov       r1      2
  mov       r2      4328040
  mul       r1      r1      8
  add       r1      r0      r1
  st        r1      r2
  mov       r1      3
  mov       r2      6952814
  mul       r1      r1      8
  add       r1      r0      r1
  st        r1      r2
  mov       r1      4
  mov       r2      9643623
  mul       r1      r1      8
  add       r1      r0      r1
  st        r1      r2
  mov       r1      5
  mov       r2      12203605
  mul       r1      r1      8
  add       r1      r0      r1
  st        r1      r2
  mov       r1      6
  mov       r2      14504250
  mul       r1      r1      8
  add       r1      r0      r1
  st        r1      r2
  mov       r1      7
  mov       r2      15955986
  mul       r1      r1      8
  add       r1      r0      r1
  st        r1      r2
  mov       r1      8
  mov       r2      16557322
  mul       r1      r1      8
  add       r1      r0      r1
  st        r1      r2
  mov       r1      9
  mov       r2      16181408
  mul       r1      r1      8
  add       r1      r0      r1
  st        r1      r2
  mov       [40]    r0
  call      (0)     simInit
  call      (0)     app#7
  call      (0)     simExit
  ret       

interpolate#0:
  mov       r0      (0)
  mov       r1      16
  ushr      r0      r0      r1
  mov       r1      255
  and       r0      r0      r1
  r2l       r0
  mov       (24)    r0
  mov       r0      (0)
  mov       r1      8
  ushr      r0      r0      r1
  mov       r1      255
  and       r0      r0      r1
  r2l       r0
  mov       (32)    r0
  mov       r0      (0)
  mov       r1      255
  and       r0      r0      r1
  r2l       r0
  mov       (40)    r0
  mov       r0      (8)
  mov       r1      16
  ushr      r0      r0      r1
  mov       r1      255
  and       r0      r0      r1
  r2l       r0
  mov       (48)    r0
  mov       r0      (8)
  mov       r1      8
  ushr      r0      r0      r1
  mov       r1      255
  and       r0      r0      r1
  r2l       r0
  mov       (56)    r0
  mov       r0      (8)
  mov       r1      255
  and       r0      r0      r1
  r2l       r0
  mov       (64)    r0
  mov       r0      (48)
  mov       r1      (24)
  fsub      r0      r0      r1
  mov       r1      (16)
  fmul      r0      r0      r1
  mov       r1      (24)
  fadd      r0      r0      r1
  l2r       r0
  mov       (72)    r0
  mov       r0      (56)
  mov       r1      (32)
  fsub      r0      r0      r1
  mov       r1      (16)
  fmul      r0      r0      r1
  mov       r1      (32)
  fadd      r0      r0      r1
  l2r       r0
  mov       (80)    r0
  mov       r0      (64)
  mov       r1      (40)
  fsub      r0      r0      r1
  mov       r1      (16)
  fmul      r0      r0      r1
  mov       r1      (40)
  fadd      r0      r0      r1
  l2r       r0
  mov       (88)    r0
  mov       r0      (72)
  mov       r1      16
  shl       r0      r0      r1
  mov       r1      (80)
  mov       r2      8
  shl       r1      r1      r2
  or        r0      r0      r1
  mov       r1      (88)
  or        r0      r0      r1
  mov       r14     r0
  ret       

colorByTemp#1:
  mov       r0      (0)
  mov       r1      100
  fge       r0      r0      r1
  cjmpz     r0      else#53
  mov       r0      [40]
  mov       r1      [32]
  mov       r2      1
  sub       r1      r1      r2
  mul       r1      r1      8
  add       r0      r0      r1
  ld        r0      r0
  jmp       next#51

else#53:
  mov       r0      0
  mov       r1      (0)
  mov       r2      100
  mov       (48)    r2
  mov       (40)    r1
  call      (40)    fmin
  mov       r1      r14
  mov       (48)    r1
  mov       (40)    r0
  call      (40)    fmax
  mov       r0      r14
  mov       r1      100
  fdiv      r0      r0      r1
  mov       r1      9
  fmul      r0      r0      r1
  mov       (8)     r0
  mov       r0      (8)
  mov       (40)    r0
  call      (40)    f2ui
  mov       r0      r14
  mov       (16)    r0
  mov       r0      [40]
  mov       r1      (16)
  mul       r1      r1      8
  add       r0      r0      r1
  ld        r0      r0
  mov       (24)    r0
  mov       r0      [40]
  mov       r1      (16)
  mov       r2      1
  add       r1      r1      r2
  mul       r1      r1      8
  add       r0      r0      r1
  ld        r0      r0
  mov       (32)    r0
  mov       r0      (24)
  mov       r1      (32)
  mov       r2      (8)
  mov       r3      (16)
  ui2fp     r3
  fsub      r2      r2      r3
  mov       (56)    r2
  mov       (48)    r1
  mov       (40)    r0
  call      (40)    interpolate#0
  mov       r0      r14

next#51:
  mov       r14     r0
  ret       

calcTemp#2:
  mov       r0      (16)
  mov       r1      (8)
  mov       r2      [0]
  mul       r1      r1      r2
  mov       r2      (0)
  add       r1      r1      r2
  mul       r1      r1      8
  add       r0      r0      r1
  ld        r0      r0
  mov       (24)    r0
  mov       r0      (8)
  mov       r1      0
  ugt       r0      r0      r1
  cjmpz     r0      else#75
  mov       r0      (16)
  mov       r1      (8)
  mov       r2      1
  sub       r1      r1      r2
  mov       r2      [0]
  mul       r1      r1      r2
  mov       r2      (0)
  add       r1      r1      r2
  mul       r1      r1      8
  add       r0      r0      r1
  ld        r0      r0
  jmp       store#73

else#75:
  mov       r0      (24)

store#73:
  mov       (32)    r0
  mov       r0      (8)
  mov       r1      [8]
  mov       r2      1
  sub       r1      r1      r2
  ult       r0      r0      r1
  cjmpz     r0      else#81
  mov       r0      (16)
  mov       r1      (8)
  mov       r2      1
  add       r1      r1      r2
  mov       r2      [0]
  mul       r1      r1      r2
  mov       r2      (0)
  add       r1      r1      r2
  mul       r1      r1      8
  add       r0      r0      r1
  ld        r0      r0
  jmp       store#79

else#81:
  mov       r0      (24)

store#79:
  mov       (40)    r0
  mov       r0      (0)
  mov       r1      0
  ugt       r0      r0      r1
  cjmpz     r0      else#87
  mov       r0      (16)
  mov       r1      (8)
  mov       r2      [0]
  mul       r1      r1      r2
  mov       r2      (0)
  add       r1      r1      r2
  mov       r2      1
  sub       r1      r1      r2
  mul       r1      r1      8
  add       r0      r0      r1
  ld        r0      r0
  jmp       store#85

else#87:
  mov       r0      (24)

store#85:
  mov       (48)    r0
  mov       r0      (0)
  mov       r1      [0]
  mov       r2      1
  sub       r1      r1      r2
  ult       r0      r0      r1
  cjmpz     r0      else#92
  mov       r0      (16)
  mov       r1      (8)
  mov       r2      [0]
  mul       r1      r1      r2
  mov       r2      (0)
  add       r1      r1      r2
  mov       r2      1
  add       r1      r1      r2
  mul       r1      r1      8
  add       r0      r0      r1
  ld        r0      r0
  jmp       store#90

else#92:
  mov       r0      (24)

store#90:
  mov       (56)    r0
  mov       r0      (24)
  mov       r1      0.25
  mov       r2      (32)
  mov       r3      (40)
  fadd      r2      r2      r3
  mov       r3      (48)
  fadd      r2      r2      r3
  mov       r3      (56)
  fadd      r2      r2      r3
  mov       r3      4
  mov       r4      (24)
  fmul      r3      r3      r4
  fsub      r2      r2      r3
  fmul      r1      r1      r2
  fadd      r0      r0      r1
  mov       r14     r0
  ret       

recalculateField#3:
  mov       r0      (0)
  mov       r1      (8)
  mov       r2      0
  mov       (32)    r2
  mov       (24)    r1
  mov       (16)    r0
  call      (16)    f#111
  ret       

g#97:
  mov       r0      (16)
  mov       r1      [0]
  uge       r0      r0      r1
  cjmpz     r0      else#100
  jmp       next#98

else#100:
  mov       r0      (16)
  mov       r1      (24)
  mov       r2      (8)
  mov       (56)    r2
  mov       (48)    r1
  mov       (40)    r0
  call      (40)    calcTemp#2
  mov       r0      r14
  mov       (32)    r0
  mov       r0      (0)
  mov       r1      (24)
  mov       r2      [0]
  mul       r1      r1      r2
  mov       r2      (16)
  add       r1      r1      r2
  mov       r2      (32)
  mul       r1      r1      8
  add       r1      r0      r1
  st        r1      r2
  mov       r0      (0)
  mov       r1      (8)
  mov       r2      (16)
  mov       r3      1
  add       r2      r2      r3
  mov       r3      (24)
  mov       (64)    r3
  mov       (56)    r2
  mov       (48)    r1
  mov       (40)    r0
  call      (40)    g#97

next#98:
  ret       

f#111:
  mov       r0      (16)
  mov       r1      [8]
  uge       r0      r0      r1
  cjmpz     r0      else#114
  jmp       next#112

else#114:
  mov       r0      (8)
  mov       r1      (0)
  mov       r2      0
  mov       r3      (16)
  mov       (48)    r3
  mov       (40)    r2
  mov       (32)    r1
  mov       (24)    r0
  call      (24)    g#97
  mov       r0      (0)
  mov       r1      (8)
  mov       r2      (16)
  mov       r3      1
  add       r2      r2      r3
  mov       (40)    r2
  mov       (32)    r1
  mov       (24)    r0
  call      (24)    f#111

next#112:
  ret       

drawField#4:
  mov       r0      (0)
  mov       r1      0
  mov       (16)    r1
  mov       (8)     r0
  call      (8)     f#137
  ret       

g#123:
  mov       r0      (8)
  mov       r1      [0]
  uge       r0      r0      r1
  cjmpz     r0      else#126
  jmp       next#124

else#126:
  mov       r0      (8)
  mov       r1      (16)
  mov       r2      (0)
  mov       r3      (16)
  mov       r4      [0]
  mul       r3      r3      r4
  mov       r4      (8)
  add       r3      r3      r4
  mul       r3      r3      8
  add       r2      r2      r3
  ld        r2      r2
  mov       (24)    r2
  call      (24)    colorByTemp#1
  mov       r2      r14
  mov       (40)    r2
  mov       (32)    r1
  mov       (24)    r0
  call      (24)    simPutPixel
  mov       r0      (0)
  mov       r1      (8)
  mov       r2      1
  add       r1      r1      r2
  mov       r2      (16)
  mov       (40)    r2
  mov       (32)    r1
  mov       (24)    r0
  call      (24)    g#123

next#124:
  ret       

f#137:
  mov       r0      (8)
  mov       r1      [8]
  uge       r0      r0      r1
  cjmpz     r0      else#140
  jmp       next#138

else#140:
  mov       r0      (0)
  mov       r1      0
  mov       r2      (8)
  mov       (32)    r2
  mov       (24)    r1
  mov       (16)    r0
  call      (16)    g#123
  mov       r0      (0)
  mov       r1      (8)
  mov       r2      1
  add       r1      r1      r2
  mov       (24)    r1
  mov       (16)    r0
  call      (16)    f#137

next#138:
  ret       

addObjectCircle#5:
  mov       r0      (0)
  mov       r1      16
  sshr      r0      r0      r1
  mov       (16)    r0
  mov       r0      (0)
  mov       r1      65535
  and       r0      r0      r1
  mov       (24)    r0
  mov       r0      (24)
  mov       r1      (16)
  mov       r2      (8)
  mov       r3      0
  mov       r4      [24]
  mov       (64)    r4
  mov       (56)    r3
  mov       (48)    r2
  mov       (40)    r1
  mov       (32)    r0
  call      (32)    outer#212
  ret       

inner#151:
  mov       r0      (16)
  mov       r1      (32)
  add       r0      r0      r1
  mov       r1      [0]
  mul       r0      r0      r1
  mov       r1      (8)
  mov       r2      (24)
  add       r1      r1      r2
  add       r0      r0      r1
  mov       (40)    r0
  mov       r0      (16)
  mov       r1      (32)
  sub       r0      r0      r1
  mov       r1      [0]
  mul       r0      r0      r1
  mov       r1      (8)
  mov       r2      (24)
  add       r1      r1      r2
  add       r0      r0      r1
  mov       (48)    r0
  mov       r0      (16)
  mov       r1      (32)
  add       r0      r0      r1
  mov       r1      [0]
  mul       r0      r0      r1
  mov       r1      (8)
  mov       r2      (24)
  sub       r1      r1      r2
  add       r0      r0      r1
  mov       (56)    r0
  mov       r0      (16)
  mov       r1      (32)
  sub       r0      r0      r1
  mov       r1      [0]
  mul       r0      r0      r1
  mov       r1      (8)
  mov       r2      (24)
  sub       r1      r1      r2
  add       r0      r0      r1
  mov       (64)    r0
  mov       r0      (16)
  mov       r1      (24)
  add       r0      r0      r1
  mov       r1      [0]
  mul       r0      r0      r1
  mov       r1      (8)
  mov       r2      (32)
  add       r1      r1      r2
  add       r0      r0      r1
  mov       (72)    r0
  mov       r0      (16)
  mov       r1      (24)
  sub       r0      r0      r1
  mov       r1      [0]
  mul       r0      r0      r1
  mov       r1      (8)
  mov       r2      (32)
  add       r1      r1      r2
  add       r0      r0      r1
  mov       (80)    r0
  mov       r0      (16)
  mov       r1      (24)
  add       r0      r0      r1
  mov       r1      [0]
  mul       r0      r0      r1
  mov       r1      (8)
  mov       r2      (32)
  sub       r1      r1      r2
  add       r0      r0      r1
  mov       (88)    r0
  mov       r0      (16)
  mov       r1      (24)
  sub       r0      r0      r1
  mov       r1      [0]
  mul       r0      r0      r1
  mov       r1      (8)
  mov       r2      (32)
  sub       r1      r1      r2
  add       r0      r0      r1
  mov       (96)    r0
  mov       r0      (0)
  mov       r1      (40)
  mov       r2      (0)
  mov       r3      (40)
  mul       r3      r3      8
  add       r2      r2      r3
  ld        r2      r2
  mov       r3      [16]
  ui2fp     r3
  fadd      r2      r2      r3
  mul       r1      r1      8
  add       r1      r0      r1
  st        r1      r2
  mov       r0      (0)
  mov       r1      (48)
  mov       r2      (0)
  mov       r3      (48)
  mul       r3      r3      8
  add       r2      r2      r3
  ld        r2      r2
  mov       r3      [16]
  ui2fp     r3
  fadd      r2      r2      r3
  mul       r1      r1      8
  add       r1      r0      r1
  st        r1      r2
  mov       r0      (0)
  mov       r1      (56)
  mov       r2      (0)
  mov       r3      (56)
  mul       r3      r3      8
  add       r2      r2      r3
  ld        r2      r2
  mov       r3      [16]
  ui2fp     r3
  fadd      r2      r2      r3
  mul       r1      r1      8
  add       r1      r0      r1
  st        r1      r2
  mov       r0      (0)
  mov       r1      (64)
  mov       r2      (0)
  mov       r3      (64)
  mul       r3      r3      8
  add       r2      r2      r3
  ld        r2      r2
  mov       r3      [16]
  ui2fp     r3
  fadd      r2      r2      r3
  mul       r1      r1      8
  add       r1      r0      r1
  st        r1      r2
  mov       r0      (0)
  mov       r1      (72)
  mov       r2      (0)
  mov       r3      (72)
  mul       r3      r3      8
  add       r2      r2      r3
  ld        r2      r2
  mov       r3      [16]
  ui2fp     r3
  fadd      r2      r2      r3
  mul       r1      r1      8
  add       r1      r0      r1
  st        r1      r2
  mov       r0      (0)
  mov       r1      (80)
  mov       r2      (0)
  mov       r3      (80)
  mul       r3      r3      8
  add       r2      r2      r3
  ld        r2      r2
  mov       r3      [16]
  ui2fp     r3
  fadd      r2      r2      r3
  mul       r1      r1      8
  add       r1      r0      r1
  st        r1      r2
  mov       r0      (0)
  mov       r1      (88)
  mov       r2      (0)
  mov       r3      (88)
  mul       r3      r3      8
  add       r2      r2      r3
  ld        r2      r2
  mov       r3      [16]
  ui2fp     r3
  fadd      r2      r2      r3
  mul       r1      r1      8
  add       r1      r0      r1
  st        r1      r2
  mov       r0      (0)
  mov       r1      (96)
  mov       r2      (0)
  mov       r3      (96)
  mul       r3      r3      8
  add       r2      r2      r3
  ld        r2      r2
  mov       r3      [16]
  ui2fp     r3
  fadd      r2      r2      r3
  mul       r1      r1      8
  add       r1      r0      r1
  st        r1      r2
  mov       r0      (32)
  mov       r1      0
  eq        r0      r0      r1
  cjmpz     r0      else#202
  mov       r0      0
  jmp       next#152

else#202:
  mov       r0      (24)
  mov       r1      (24)
  mul       r0      r0      r1
  mov       r1      (32)
  mov       r2      1
  sub       r1      r1      r2
  mov       r2      (32)
  mov       r3      1
  sub       r2      r2      r3
  mul       r1      r1      r2
  add       r0      r0      r1
  mov       r1      [24]
  mov       r2      [24]
  mul       r1      r1      r2
  ult       r0      r0      r1
  cjmpz     r0      else#207
  mov       r0      (32)
  jmp       next#152

else#207:
  mov       r0      (0)
  mov       r1      (8)
  mov       r2      (16)
  mov       r3      (24)
  mov       r4      (32)
  mov       r5      1
  sub       r4      r4      r5
  mov       (136)   r4
  mov       (128)   r3
  mov       (120)   r2
  mov       (112)   r1
  mov       (104)   r0
  call      (104)   inner#151
  mov       r0      r14

next#152:
  mov       r14     r0
  ret       

outer#212:
  mov       r0      (24)
  mov       r1      (32)
  uge       r0      r0      r1
  cjmpz     r0      else#215
  jmp       next#213

else#215:
  mov       r0      (16)
  mov       r1      (8)
  mov       r2      (0)
  mov       r3      (24)
  mov       r4      (32)
  mov       (80)    r4
  mov       (72)    r3
  mov       (64)    r2
  mov       (56)    r1
  mov       (48)    r0
  call      (48)    inner#151
  mov       r0      r14
  mov       (40)    r0
  mov       r0      (0)
  mov       r1      (8)
  mov       r2      (16)
  mov       r3      (24)
  mov       r4      1
  add       r3      r3      r4
  mov       r4      (40)
  mov       (80)    r4
  mov       (72)    r3
  mov       (64)    r2
  mov       (56)    r1
  mov       (48)    r0
  call      (48)    outer#212

next#213:
  ret       

handleClick#6:
  call      (8)     simHasClick
  mov       r0      r14
  cjmpz     r0      next#225
  call      (8)     simGetClick
  mov       r0      r14
  mov       r1      (0)
  mov       (16)    r1
  mov       (8)     r0
  call      (8)     addObjectCircle#5
  mov       r0      (0)
  mov       (8)     r0
  call      (8)     handleClick#6
  jmp       next#225

next#225:
  ret       

app#7:
  mov       r0      [0]
  mov       r1      [8]
  mul       r0      r0      r1
  mul       r0      r0      8
  alc       r0      r0
  mov       (0)     r0
  mov       r0      [0]
  mov       r1      [8]
  mul       r0      r0      r1
  mul       r0      r0      8
  alc       r0      r0
  mov       (8)     r0
  mov       r0      (0)
  mov       r1      (8)
  mov       (24)    r1
  mov       (16)    r0
  call      (16)    f#238
  ret       

f#238:
  mov       r0      (0)
  mov       (16)    r0
  call      (16)    handleClick#6
  mov       r0      (8)
  mov       (16)    r0
  call      (16)    drawField#4
  call      (16)    simFlush
  mov       r0      (0)
  mov       r1      (8)
  mov       (24)    r1
  mov       (16)    r0
  call      (16)    recalculateField#3
  mov       r0      (8)
  mov       r1      (0)
  mov       (24)    r1
  mov       (16)    r0
  call      (16)    f#238
  ret       
