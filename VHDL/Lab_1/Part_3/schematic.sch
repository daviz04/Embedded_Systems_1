# File saved with Nlview 7.8.0 2024-04-26 e1825d835c VDI=44 GEI=38 GUI=JA:24.0 threadsafe
# 
# non-default properties - (restore without -noprops)
property -colorscheme classic
property attrfontsize 8
property autobundle 1
property backgroundcolor #21222b
property boxcolor0 #797f8e
property boxcolor1 #797f8e
property boxcolor2 #797f8e
property boxinstcolor #f7f8f9
property boxpincolor #f7f8f9
property buscolor #009633
property closeenough 5
property createnetattrdsp 2048
property decorate 1
property elidetext 40
property fillcolor1 #50306c
property fillcolor2 #2e446d
property fillcolor3 #f0f0f0
property gatecellname 2
property instattrmax 30
property instdrag 15
property instorder 1
property marksize 12
property maxfontsize 15
property maxzoom 6.25
property netcolor #628d30
property objecthighlight0 #fe00f6
property objecthighlight1 #ffea00
property objecthighlight2 #84e413
property objecthighlight3 #246aff
property objecthighlight4 #7114d8
property objecthighlight5 #ffa358
property objecthighlight6 #ff2b2b
property objecthighlight7 #00e0ff
property objecthighlight8 #c0ca33
property objecthighlight9 #b16eff
property objecthighlight10 #46a466
property objecthighlight11 #caff78
property objecthighlight12 #ab47bc
property objecthighlight13 #b4602c
property objecthighlight14 #c20f8c
property objecthighlight15 #00ffaa
property objecthighlight16 #ff9fe4
property objecthighlight17 #ff8019
property objecthighlight18 #26b3ff
property objecthighlight19 #e5551c
property overlaycolor #628d30
property pbuscolor #ffffff
property pbusnamecolor #f7f8f9
property pinattrmax 20
property pinorder 2
property pinpermute 0
property portcolor #ffffff
property portnamecolor #f7f8f9
property ripindexfontsize 4
property rippercolor #ffffff
property rubberbandcolor #f7f8f9
property rubberbandfontsize 16
property selectattr 0
property selectionappearance 2
property selectioncolor #58a2ff
property sheetheight 44
property sheetwidth 68
property showmarks 1
property shownetname 0
property showpagenumbers 1
property showripindex 1
property timelimit 1
#
module new Segment work:Segment:NOFILE -nosplit
load symbol RTL_INV work INV pinBus I0 input [3:0] pinBus O output [3:0] fillcolor 1
load symbol RTL_ROM work GEN pinBus A input.left [3:0] pinBus O output.right [6:0] fillcolor 1
load symbol RTL_MUX7 work MUX pinBus I0 input.left [6:0] pinBus I1 input.left [6:0] pinBus O output.right [6:0] pinBus S input.bot [3:0] fillcolor 1
load portBus DSI input [3:0] -attr @name DSI[3:0] -pg 1 -lvl 0 -x 0 -y 40
load portBus DSO output [3:0] -attr @name DSO[3:0] -pg 1 -lvl 11 -x 3150 -y 40
load portBus X input [3:0] -attr @name X[3:0] -pg 1 -lvl 0 -x 0 -y 150
load portBus Y output [6:0] -attr @name Y[6:0] -pg 1 -lvl 11 -x 3150 -y 140
load inst DSO_i RTL_INV work -attr @cell(#f7f8f9) RTL_INV -pinBusAttr I0 @name I0[3:0] -pinBusAttr O @name O[3:0] -pg 1 -lvl 10 -x 3030 -y 40
load inst Y_i RTL_ROM work -attr @cell(#f7f8f9) RTL_ROM -pinBusAttr A @name A[3:0] -pinBusAttr O @name O[6:0] -pg 1 -lvl 1 -x 50 -y 150
load inst Y_i__0 RTL_MUX7 work -attr @cell(#f7f8f9) RTL_MUX -pinBusAttr I0 @name I0[6:0] -pinBusAttr I0 @attr S=4'b1000 -pinBusAttr I1 @name I1[6:0] -pinBusAttr I1 @attr S=default -pinBusAttr O @name O[6:0] -pinBusAttr S @name S[3:0] -pg 1 -lvl 2 -x 310 -y 140
load inst Y_i__1 RTL_MUX7 work -attr @cell(#f7f8f9) RTL_MUX -pinBusAttr I0 @name I0[6:0] -pinBusAttr I0 @attr V=B\"0001111\",\ S=4'b0111 -pinBusAttr I1 @name I1[6:0] -pinBusAttr I1 @attr S=default -pinBusAttr O @name O[6:0] -pinBusAttr S @name S[3:0] -pg 1 -lvl 3 -x 650 -y 140
load inst Y_i__2 RTL_MUX7 work -attr @cell(#f7f8f9) RTL_MUX -pinBusAttr I0 @name I0[6:0] -pinBusAttr I0 @attr V=B\"1100000\",\ S=4'b0110 -pinBusAttr I1 @name I1[6:0] -pinBusAttr I1 @attr S=default -pinBusAttr O @name O[6:0] -pinBusAttr S @name S[3:0] -pg 1 -lvl 4 -x 990 -y 140
load inst Y_i__3 RTL_MUX7 work -attr @cell(#f7f8f9) RTL_MUX -pinBusAttr I0 @name I0[6:0] -pinBusAttr I0 @attr V=B\"0100100\",\ S=4'b0101 -pinBusAttr I1 @name I1[6:0] -pinBusAttr I1 @attr S=default -pinBusAttr O @name O[6:0] -pinBusAttr S @name S[3:0] -pg 1 -lvl 5 -x 1330 -y 140
load inst Y_i__4 RTL_MUX7 work -attr @cell(#f7f8f9) RTL_MUX -pinBusAttr I0 @name I0[6:0] -pinBusAttr I0 @attr V=B\"1001100\",\ S=4'b0100 -pinBusAttr I1 @name I1[6:0] -pinBusAttr I1 @attr S=default -pinBusAttr O @name O[6:0] -pinBusAttr S @name S[3:0] -pg 1 -lvl 6 -x 1670 -y 140
load inst Y_i__5 RTL_MUX7 work -attr @cell(#f7f8f9) RTL_MUX -pinBusAttr I0 @name I0[6:0] -pinBusAttr I0 @attr V=B\"0000110\",\ S=4'b0011 -pinBusAttr I1 @name I1[6:0] -pinBusAttr I1 @attr S=default -pinBusAttr O @name O[6:0] -pinBusAttr S @name S[3:0] -pg 1 -lvl 7 -x 2010 -y 140
load inst Y_i__6 RTL_MUX7 work -attr @cell(#f7f8f9) RTL_MUX -pinBusAttr I0 @name I0[6:0] -pinBusAttr I0 @attr V=B\"0010010\",\ S=4'b0010 -pinBusAttr I1 @name I1[6:0] -pinBusAttr I1 @attr S=default -pinBusAttr O @name O[6:0] -pinBusAttr S @name S[3:0] -pg 1 -lvl 8 -x 2350 -y 140
load inst Y_i__7 RTL_MUX7 work -attr @cell(#f7f8f9) RTL_MUX -pinBusAttr I0 @name I0[6:0] -pinBusAttr I0 @attr V=B\"1001111\",\ S=4'b0001 -pinBusAttr I1 @name I1[6:0] -pinBusAttr I1 @attr S=default -pinBusAttr O @name O[6:0] -pinBusAttr S @name S[3:0] -pg 1 -lvl 9 -x 2690 -y 140
load inst Y_i__8 RTL_MUX7 work -attr @cell(#f7f8f9) RTL_MUX -pinBusAttr I0 @name I0[6:0] -pinBusAttr I0 @attr V=B\"0000001\",\ S=4'b0000 -pinBusAttr I1 @name I1[6:0] -pinBusAttr I1 @attr S=default -pinBusAttr O @name O[6:0] -pinBusAttr S @name S[3:0] -pg 1 -lvl 10 -x 3030 -y 140
load net <const0> -ground -pin Y_i__0 I0[6] -pin Y_i__0 I0[5] -pin Y_i__0 I0[4] -pin Y_i__0 I0[3] -pin Y_i__0 I0[2] -pin Y_i__0 I0[1] -pin Y_i__0 I0[0] -pin Y_i__1 I0[6] -pin Y_i__1 I0[5] -pin Y_i__1 I0[4] -pin Y_i__2 I0[4] -pin Y_i__2 I0[3] -pin Y_i__2 I0[2] -pin Y_i__2 I0[1] -pin Y_i__2 I0[0] -pin Y_i__3 I0[6] -pin Y_i__3 I0[4] -pin Y_i__3 I0[3] -pin Y_i__3 I0[1] -pin Y_i__3 I0[0] -pin Y_i__4 I0[5] -pin Y_i__4 I0[4] -pin Y_i__4 I0[1] -pin Y_i__4 I0[0] -pin Y_i__5 I0[6] -pin Y_i__5 I0[5] -pin Y_i__5 I0[4] -pin Y_i__5 I0[3] -pin Y_i__5 I0[0] -pin Y_i__6 I0[6] -pin Y_i__6 I0[5] -pin Y_i__6 I0[3] -pin Y_i__6 I0[2] -pin Y_i__6 I0[0] -pin Y_i__7 I0[5] -pin Y_i__7 I0[4] -pin Y_i__8 I0[6] -pin Y_i__8 I0[5] -pin Y_i__8 I0[4] -pin Y_i__8 I0[3] -pin Y_i__8 I0[2] -pin Y_i__8 I0[1]
load net <const1> -power -pin Y_i__1 I0[3] -pin Y_i__1 I0[2] -pin Y_i__1 I0[1] -pin Y_i__1 I0[0] -pin Y_i__2 I0[6] -pin Y_i__2 I0[5] -pin Y_i__3 I0[5] -pin Y_i__3 I0[2] -pin Y_i__4 I0[6] -pin Y_i__4 I0[3] -pin Y_i__4 I0[2] -pin Y_i__5 I0[2] -pin Y_i__5 I0[1] -pin Y_i__6 I0[4] -pin Y_i__6 I0[1] -pin Y_i__7 I0[6] -pin Y_i__7 I0[3] -pin Y_i__7 I0[2] -pin Y_i__7 I0[1] -pin Y_i__7 I0[0] -pin Y_i__8 I0[0]
load net DSI[0] -attr @rip DSI[0] -port DSI[0] -pin DSO_i I0[0]
load net DSI[1] -attr @rip DSI[1] -port DSI[1] -pin DSO_i I0[1]
load net DSI[2] -attr @rip DSI[2] -port DSI[2] -pin DSO_i I0[2]
load net DSI[3] -attr @rip DSI[3] -port DSI[3] -pin DSO_i I0[3]
load net DSO[0] -attr @rip O[0] -port DSO[0] -pin DSO_i O[0]
load net DSO[1] -attr @rip O[1] -port DSO[1] -pin DSO_i O[1]
load net DSO[2] -attr @rip O[2] -port DSO[2] -pin DSO_i O[2]
load net DSO[3] -attr @rip O[3] -port DSO[3] -pin DSO_i O[3]
load net X[0] -attr @rip X[0] -port X[0] -pin Y_i A[0] -pin Y_i__0 S[0] -pin Y_i__1 S[0] -pin Y_i__2 S[0] -pin Y_i__3 S[0] -pin Y_i__4 S[0] -pin Y_i__5 S[0] -pin Y_i__6 S[0] -pin Y_i__7 S[0] -pin Y_i__8 S[0]
load net X[1] -attr @rip X[1] -port X[1] -pin Y_i A[1] -pin Y_i__0 S[1] -pin Y_i__1 S[1] -pin Y_i__2 S[1] -pin Y_i__3 S[1] -pin Y_i__4 S[1] -pin Y_i__5 S[1] -pin Y_i__6 S[1] -pin Y_i__7 S[1] -pin Y_i__8 S[1]
load net X[2] -attr @rip X[2] -port X[2] -pin Y_i A[2] -pin Y_i__0 S[2] -pin Y_i__1 S[2] -pin Y_i__2 S[2] -pin Y_i__3 S[2] -pin Y_i__4 S[2] -pin Y_i__5 S[2] -pin Y_i__6 S[2] -pin Y_i__7 S[2] -pin Y_i__8 S[2]
load net X[3] -attr @rip X[3] -port X[3] -pin Y_i A[3] -pin Y_i__0 S[3] -pin Y_i__1 S[3] -pin Y_i__2 S[3] -pin Y_i__3 S[3] -pin Y_i__4 S[3] -pin Y_i__5 S[3] -pin Y_i__6 S[3] -pin Y_i__7 S[3] -pin Y_i__8 S[3]
load net Y[0] -attr @rip O[0] -port Y[0] -pin Y_i__8 O[0]
load net Y[1] -attr @rip O[1] -port Y[1] -pin Y_i__8 O[1]
load net Y[2] -attr @rip O[2] -port Y[2] -pin Y_i__8 O[2]
load net Y[3] -attr @rip O[3] -port Y[3] -pin Y_i__8 O[3]
load net Y[4] -attr @rip O[4] -port Y[4] -pin Y_i__8 O[4]
load net Y[5] -attr @rip O[5] -port Y[5] -pin Y_i__8 O[5]
load net Y[6] -attr @rip O[6] -port Y[6] -pin Y_i__8 O[6]
load net Y_i__0_n_0 -attr @rip O[6] -pin Y_i__0 O[6] -pin Y_i__1 I1[6]
load net Y_i__0_n_1 -attr @rip O[5] -pin Y_i__0 O[5] -pin Y_i__1 I1[5]
load net Y_i__0_n_2 -attr @rip O[4] -pin Y_i__0 O[4] -pin Y_i__1 I1[4]
load net Y_i__0_n_3 -attr @rip O[3] -pin Y_i__0 O[3] -pin Y_i__1 I1[3]
load net Y_i__0_n_4 -attr @rip O[2] -pin Y_i__0 O[2] -pin Y_i__1 I1[2]
load net Y_i__0_n_5 -attr @rip O[1] -pin Y_i__0 O[1] -pin Y_i__1 I1[1]
load net Y_i__0_n_6 -attr @rip O[0] -pin Y_i__0 O[0] -pin Y_i__1 I1[0]
load net Y_i__1_n_0 -attr @rip O[6] -pin Y_i__1 O[6] -pin Y_i__2 I1[6]
load net Y_i__1_n_1 -attr @rip O[5] -pin Y_i__1 O[5] -pin Y_i__2 I1[5]
load net Y_i__1_n_2 -attr @rip O[4] -pin Y_i__1 O[4] -pin Y_i__2 I1[4]
load net Y_i__1_n_3 -attr @rip O[3] -pin Y_i__1 O[3] -pin Y_i__2 I1[3]
load net Y_i__1_n_4 -attr @rip O[2] -pin Y_i__1 O[2] -pin Y_i__2 I1[2]
load net Y_i__1_n_5 -attr @rip O[1] -pin Y_i__1 O[1] -pin Y_i__2 I1[1]
load net Y_i__1_n_6 -attr @rip O[0] -pin Y_i__1 O[0] -pin Y_i__2 I1[0]
load net Y_i__2_n_0 -attr @rip O[6] -pin Y_i__2 O[6] -pin Y_i__3 I1[6]
load net Y_i__2_n_1 -attr @rip O[5] -pin Y_i__2 O[5] -pin Y_i__3 I1[5]
load net Y_i__2_n_2 -attr @rip O[4] -pin Y_i__2 O[4] -pin Y_i__3 I1[4]
load net Y_i__2_n_3 -attr @rip O[3] -pin Y_i__2 O[3] -pin Y_i__3 I1[3]
load net Y_i__2_n_4 -attr @rip O[2] -pin Y_i__2 O[2] -pin Y_i__3 I1[2]
load net Y_i__2_n_5 -attr @rip O[1] -pin Y_i__2 O[1] -pin Y_i__3 I1[1]
load net Y_i__2_n_6 -attr @rip O[0] -pin Y_i__2 O[0] -pin Y_i__3 I1[0]
load net Y_i__3_n_0 -attr @rip O[6] -pin Y_i__3 O[6] -pin Y_i__4 I1[6]
load net Y_i__3_n_1 -attr @rip O[5] -pin Y_i__3 O[5] -pin Y_i__4 I1[5]
load net Y_i__3_n_2 -attr @rip O[4] -pin Y_i__3 O[4] -pin Y_i__4 I1[4]
load net Y_i__3_n_3 -attr @rip O[3] -pin Y_i__3 O[3] -pin Y_i__4 I1[3]
load net Y_i__3_n_4 -attr @rip O[2] -pin Y_i__3 O[2] -pin Y_i__4 I1[2]
load net Y_i__3_n_5 -attr @rip O[1] -pin Y_i__3 O[1] -pin Y_i__4 I1[1]
load net Y_i__3_n_6 -attr @rip O[0] -pin Y_i__3 O[0] -pin Y_i__4 I1[0]
load net Y_i__4_n_0 -attr @rip O[6] -pin Y_i__4 O[6] -pin Y_i__5 I1[6]
load net Y_i__4_n_1 -attr @rip O[5] -pin Y_i__4 O[5] -pin Y_i__5 I1[5]
load net Y_i__4_n_2 -attr @rip O[4] -pin Y_i__4 O[4] -pin Y_i__5 I1[4]
load net Y_i__4_n_3 -attr @rip O[3] -pin Y_i__4 O[3] -pin Y_i__5 I1[3]
load net Y_i__4_n_4 -attr @rip O[2] -pin Y_i__4 O[2] -pin Y_i__5 I1[2]
load net Y_i__4_n_5 -attr @rip O[1] -pin Y_i__4 O[1] -pin Y_i__5 I1[1]
load net Y_i__4_n_6 -attr @rip O[0] -pin Y_i__4 O[0] -pin Y_i__5 I1[0]
load net Y_i__5_n_0 -attr @rip O[6] -pin Y_i__5 O[6] -pin Y_i__6 I1[6]
load net Y_i__5_n_1 -attr @rip O[5] -pin Y_i__5 O[5] -pin Y_i__6 I1[5]
load net Y_i__5_n_2 -attr @rip O[4] -pin Y_i__5 O[4] -pin Y_i__6 I1[4]
load net Y_i__5_n_3 -attr @rip O[3] -pin Y_i__5 O[3] -pin Y_i__6 I1[3]
load net Y_i__5_n_4 -attr @rip O[2] -pin Y_i__5 O[2] -pin Y_i__6 I1[2]
load net Y_i__5_n_5 -attr @rip O[1] -pin Y_i__5 O[1] -pin Y_i__6 I1[1]
load net Y_i__5_n_6 -attr @rip O[0] -pin Y_i__5 O[0] -pin Y_i__6 I1[0]
load net Y_i__6_n_0 -attr @rip O[6] -pin Y_i__6 O[6] -pin Y_i__7 I1[6]
load net Y_i__6_n_1 -attr @rip O[5] -pin Y_i__6 O[5] -pin Y_i__7 I1[5]
load net Y_i__6_n_2 -attr @rip O[4] -pin Y_i__6 O[4] -pin Y_i__7 I1[4]
load net Y_i__6_n_3 -attr @rip O[3] -pin Y_i__6 O[3] -pin Y_i__7 I1[3]
load net Y_i__6_n_4 -attr @rip O[2] -pin Y_i__6 O[2] -pin Y_i__7 I1[2]
load net Y_i__6_n_5 -attr @rip O[1] -pin Y_i__6 O[1] -pin Y_i__7 I1[1]
load net Y_i__6_n_6 -attr @rip O[0] -pin Y_i__6 O[0] -pin Y_i__7 I1[0]
load net Y_i__7_n_0 -attr @rip O[6] -pin Y_i__7 O[6] -pin Y_i__8 I1[6]
load net Y_i__7_n_1 -attr @rip O[5] -pin Y_i__7 O[5] -pin Y_i__8 I1[5]
load net Y_i__7_n_2 -attr @rip O[4] -pin Y_i__7 O[4] -pin Y_i__8 I1[4]
load net Y_i__7_n_3 -attr @rip O[3] -pin Y_i__7 O[3] -pin Y_i__8 I1[3]
load net Y_i__7_n_4 -attr @rip O[2] -pin Y_i__7 O[2] -pin Y_i__8 I1[2]
load net Y_i__7_n_5 -attr @rip O[1] -pin Y_i__7 O[1] -pin Y_i__8 I1[1]
load net Y_i__7_n_6 -attr @rip O[0] -pin Y_i__7 O[0] -pin Y_i__8 I1[0]
load net Y_i_n_0 -attr @rip O[6] -pin Y_i O[6] -pin Y_i__0 I1[6]
load net Y_i_n_1 -attr @rip O[5] -pin Y_i O[5] -pin Y_i__0 I1[5]
load net Y_i_n_2 -attr @rip O[4] -pin Y_i O[4] -pin Y_i__0 I1[4]
load net Y_i_n_3 -attr @rip O[3] -pin Y_i O[3] -pin Y_i__0 I1[3]
load net Y_i_n_4 -attr @rip O[2] -pin Y_i O[2] -pin Y_i__0 I1[2]
load net Y_i_n_5 -attr @rip O[1] -pin Y_i O[1] -pin Y_i__0 I1[1]
load net Y_i_n_6 -attr @rip O[0] -pin Y_i O[0] -pin Y_i__0 I1[0]
load netBundle @DSI 4 DSI[3] DSI[2] DSI[1] DSI[0] -autobundled
netbloc @DSI 1 0 10 NJ 40 NJ 40 NJ 40 NJ 40 NJ 40 NJ 40 NJ 40 NJ 40 NJ 40 NJ
load netBundle @X 4 X[3] X[2] X[1] X[0] -autobundled
netbloc @X 1 0 10 20 200 NJ 200N N 200N N 200N N 200N N 200N N 200N N 200N N 200N N
load netBundle @DSO 4 DSO[3] DSO[2] DSO[1] DSO[0] -autobundled
netbloc @DSO 1 10 1 NJ 40
load netBundle @Y 7 Y[6] Y[5] Y[4] Y[3] Y[2] Y[1] Y[0] -autobundled
netbloc @Y 1 10 1 NJ 140
load netBundle @Y_i_n_ 7 Y_i_n_0 Y_i_n_1 Y_i_n_2 Y_i_n_3 Y_i_n_4 Y_i_n_5 Y_i_n_6 -autobundled
netbloc @Y_i_n_ 1 1 1 NJ 150
load netBundle @Y_i__0_n_ 7 Y_i__0_n_0 Y_i__0_n_1 Y_i__0_n_2 Y_i__0_n_3 Y_i__0_n_4 Y_i__0_n_5 Y_i__0_n_6 -autobundled
netbloc @Y_i__0_n_ 1 2 1 430 140n
load netBundle @Y_i__1_n_ 7 Y_i__1_n_0 Y_i__1_n_1 Y_i__1_n_2 Y_i__1_n_3 Y_i__1_n_4 Y_i__1_n_5 Y_i__1_n_6 -autobundled
netbloc @Y_i__1_n_ 1 3 1 770 140n
load netBundle @Y_i__2_n_ 7 Y_i__2_n_0 Y_i__2_n_1 Y_i__2_n_2 Y_i__2_n_3 Y_i__2_n_4 Y_i__2_n_5 Y_i__2_n_6 -autobundled
netbloc @Y_i__2_n_ 1 4 1 1110 140n
load netBundle @Y_i__3_n_ 7 Y_i__3_n_0 Y_i__3_n_1 Y_i__3_n_2 Y_i__3_n_3 Y_i__3_n_4 Y_i__3_n_5 Y_i__3_n_6 -autobundled
netbloc @Y_i__3_n_ 1 5 1 1450 140n
load netBundle @Y_i__4_n_ 7 Y_i__4_n_0 Y_i__4_n_1 Y_i__4_n_2 Y_i__4_n_3 Y_i__4_n_4 Y_i__4_n_5 Y_i__4_n_6 -autobundled
netbloc @Y_i__4_n_ 1 6 1 1790 140n
load netBundle @Y_i__5_n_ 7 Y_i__5_n_0 Y_i__5_n_1 Y_i__5_n_2 Y_i__5_n_3 Y_i__5_n_4 Y_i__5_n_5 Y_i__5_n_6 -autobundled
netbloc @Y_i__5_n_ 1 7 1 2130 140n
load netBundle @Y_i__6_n_ 7 Y_i__6_n_0 Y_i__6_n_1 Y_i__6_n_2 Y_i__6_n_3 Y_i__6_n_4 Y_i__6_n_5 Y_i__6_n_6 -autobundled
netbloc @Y_i__6_n_ 1 8 1 2470 140n
load netBundle @Y_i__7_n_ 7 Y_i__7_n_0 Y_i__7_n_1 Y_i__7_n_2 Y_i__7_n_3 Y_i__7_n_4 Y_i__7_n_5 Y_i__7_n_6 -autobundled
netbloc @Y_i__7_n_ 1 9 1 2810 140n
levelinfo -pg 1 0 50 310 650 990 1330 1670 2010 2350 2690 3030 3150
pagesize -pg 1 -db -bbox -sgen -100 0 3260 230
show
fullfit
#
# initialize ictrl to current module Segment work:Segment:NOFILE
ictrl init topinfo |
