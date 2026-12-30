v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {ics55_cmp   /   ICS55} -240 -150 0 0 0.4 0.4 {layer=4}
C {iopin.sym} -240 0 0 0 {name=P0 lab=vdd}
C {iopin.sym} -240 40 0 0 {name=P1 lab=g}
C {iopin.sym} -240 80 0 0 {name=P2 lab=inp}
C {iopin.sym} -240 120 0 0 {name=P3 lab=inn}
C {iopin.sym} -240 160 0 0 {name=P4 lab=en}
C {iopin.sym} -240 200 0 0 {name=P5 lab=hys}
C {iopin.sym} -240 240 0 0 {name=P6 lab=out}
C {ics55_pr/nmod3p3_lp.sym} 0 0 0 0 {name=Mdisn w=2u l=0.5u nf=1 mr=1 m=1}
C {lab_pin.sym} 20 -30 0 1 {name=L0_0 lab=enb}
C {lab_pin.sym} -20 0 0 0 {name=L0_1 lab=en}
C {lab_pin.sym} 20 30 0 1 {name=L0_2 lab=g}
N 20 0 175 0 {}
C {lab_pin.sym} 175 0 0 1 {name=L0_3 lab=g}
C {ics55_pr/pmod3p3_lp.sym} 400 0 0 0 {name=Mdisp w=4u l=0.5u nf=1 mr=1 m=1}
C {lab_pin.sym} 420 30 0 1 {name=L1_0 lab=enb}
C {lab_pin.sym} 380 0 0 0 {name=L1_1 lab=en}
C {lab_pin.sym} 420 -30 0 1 {name=L1_2 lab=vdd}
N 420 0 575 0 {}
C {lab_pin.sym} 575 0 0 1 {name=L1_3 lab=vdd}
C {ics55_pr/pmod3p3_lp.sym} 800 0 0 0 {name=Mbias_ref w=4u l=4u nf=1 mr=1 m=1}
C {lab_pin.sym} 820 30 0 1 {name=L2_0 lab=bp}
C {lab_pin.sym} 780 0 0 0 {name=L2_1 lab=bp}
C {lab_pin.sym} 820 -30 0 1 {name=L2_2 lab=vdd}
N 820 0 975 0 {}
C {lab_pin.sym} 975 0 0 1 {name=L2_3 lab=vdd}
C {ics55_pr/pmod3p3_lp.sym} 1200 0 0 0 {name=Mbias_out0 w=4u l=4u nf=1 mr=1 m=1}
C {lab_pin.sym} 1220 30 0 1 {name=L3_0 lab=tail}
C {lab_pin.sym} 1180 0 0 0 {name=L3_1 lab=bp}
C {lab_pin.sym} 1220 -30 0 1 {name=L3_2 lab=vdd}
N 1220 0 1375 0 {}
C {lab_pin.sym} 1375 0 0 1 {name=L3_3 lab=vdd}
C {ics55_pr/pmod3p3_lp.sym} 0 220 0 0 {name=Mbias_out1 w=4u l=4u nf=1 mr=1 m=1}
C {lab_pin.sym} 20 250 0 1 {name=L4_0 lab=tail}
C {lab_pin.sym} -20 220 0 0 {name=L4_1 lab=bp}
C {lab_pin.sym} 20 190 0 1 {name=L4_2 lab=vdd}
N 20 220 175 220 {}
C {lab_pin.sym} 175 220 0 1 {name=L4_3 lab=vdd}
C {ics55_pr/re_ppo_sab_3t.sym} 400 220 0 0 {name=RRbias_0 w=0.6u l=125u mr=1 flag_cc=1 format="@spiceprefix@name @pinlist @model w=@w l=@l mr=1 flag_cc=@flag_cc"}
C {lab_pin.sym} 400 190 0 0 {name=L5_0 lab=bp}
C {lab_pin.sym} 400 250 0 0 {name=L5_1 lab=bias_1}
N 420 220 575 220 {}
C {lab_pin.sym} 575 220 0 1 {name=L5_2 lab=g}
C {ics55_pr/re_ppo_sab_3t.sym} 800 220 0 0 {name=RRbias_1 w=0.6u l=125u mr=1 flag_cc=1 format="@spiceprefix@name @pinlist @model w=@w l=@l mr=1 flag_cc=@flag_cc"}
C {lab_pin.sym} 800 190 0 0 {name=L6_0 lab=bias_1}
C {lab_pin.sym} 800 250 0 0 {name=L6_1 lab=bias_2}
N 820 220 975 220 {}
C {lab_pin.sym} 975 220 0 1 {name=L6_2 lab=g}
C {ics55_pr/re_ppo_sab_3t.sym} 1200 220 0 0 {name=RRbias_2 w=0.6u l=125u mr=1 flag_cc=1 format="@spiceprefix@name @pinlist @model w=@w l=@l mr=1 flag_cc=@flag_cc"}
C {lab_pin.sym} 1200 190 0 0 {name=L7_0 lab=bias_2}
C {lab_pin.sym} 1200 250 0 0 {name=L7_1 lab=bias_3}
N 1220 220 1375 220 {}
C {lab_pin.sym} 1375 220 0 1 {name=L7_2 lab=g}
C {ics55_pr/re_ppo_sab_3t.sym} 0 440 0 0 {name=RRbias_3 w=0.6u l=125u mr=1 flag_cc=1 format="@spiceprefix@name @pinlist @model w=@w l=@l mr=1 flag_cc=@flag_cc"}
C {lab_pin.sym} 0 410 0 0 {name=L8_0 lab=bias_3}
C {lab_pin.sym} 0 470 0 0 {name=L8_1 lab=bias_4}
N 20 440 175 440 {}
C {lab_pin.sym} 175 440 0 1 {name=L8_2 lab=g}
C {ics55_pr/re_ppo_sab_3t.sym} 400 440 0 0 {name=RRbias_4 w=0.6u l=125u mr=1 flag_cc=1 format="@spiceprefix@name @pinlist @model w=@w l=@l mr=1 flag_cc=@flag_cc"}
C {lab_pin.sym} 400 410 0 0 {name=L9_0 lab=bias_4}
C {lab_pin.sym} 400 470 0 0 {name=L9_1 lab=bias_5}
N 420 440 575 440 {}
C {lab_pin.sym} 575 440 0 1 {name=L9_2 lab=g}
C {ics55_pr/re_ppo_sab_3t.sym} 800 440 0 0 {name=RRbias_5 w=0.6u l=125u mr=1 flag_cc=1 format="@spiceprefix@name @pinlist @model w=@w l=@l mr=1 flag_cc=@flag_cc"}
C {lab_pin.sym} 800 410 0 0 {name=L10_0 lab=bias_5}
C {lab_pin.sym} 800 470 0 0 {name=L10_1 lab=foot}
N 820 440 975 440 {}
C {lab_pin.sym} 975 440 0 1 {name=L10_2 lab=g}
C {ics55_pr/nmod3p3_lp.sym} 1200 440 0 0 {name=Menable w=3u l=1u nf=1 mr=1 m=1}
C {lab_pin.sym} 1220 410 0 1 {name=L11_0 lab=foot}
C {lab_pin.sym} 1180 440 0 0 {name=L11_1 lab=en}
C {lab_pin.sym} 1220 470 0 1 {name=L11_2 lab=g}
N 1220 440 1375 440 {}
C {lab_pin.sym} 1375 440 0 1 {name=L11_3 lab=g}
C {ics55_pr/pmod3p3_lp.sym} 0 660 0 0 {name=Msleep w=2u l=1u nf=1 mr=1 m=1}
C {lab_pin.sym} 20 690 0 1 {name=L12_0 lab=bp}
C {lab_pin.sym} -20 660 0 0 {name=L12_1 lab=en}
C {lab_pin.sym} 20 630 0 1 {name=L12_2 lab=vdd}
N 20 660 175 660 {}
C {lab_pin.sym} 175 660 0 1 {name=L12_3 lab=vdd}
C {ics55_pr/pmod3p3_lp.sym} 400 660 0 0 {name=Mdp0_p w=10u l=4u nf=1 mr=1 m=1}
C {lab_pin.sym} 420 690 0 1 {name=L13_0 lab=diode}
C {lab_pin.sym} 380 660 0 0 {name=L13_1 lab=inp}
C {lab_pin.sym} 420 630 0 1 {name=L13_2 lab=tail}
N 420 660 575 660 {}
C {lab_pin.sym} 575 660 0 1 {name=L13_3 lab=vdd}
C {ics55_pr/pmod3p3_lp.sym} 800 660 0 0 {name=Mdp0_n w=10u l=4u nf=1 mr=1 m=1}
C {lab_pin.sym} 820 690 0 1 {name=L14_0 lab=amp}
C {lab_pin.sym} 780 660 0 0 {name=L14_1 lab=inn}
C {lab_pin.sym} 820 630 0 1 {name=L14_2 lab=tail}
N 820 660 975 660 {}
C {lab_pin.sym} 975 660 0 1 {name=L14_3 lab=vdd}
C {ics55_pr/nmod3p3_lp.sym} 1200 660 0 0 {name=Mnm0_ref w=10u l=6u nf=1 mr=1 m=1}
C {lab_pin.sym} 1220 630 0 1 {name=L15_0 lab=diode}
C {lab_pin.sym} 1180 660 0 0 {name=L15_1 lab=diode}
C {lab_pin.sym} 1220 690 0 1 {name=L15_2 lab=g}
N 1220 660 1375 660 {}
C {lab_pin.sym} 1375 660 0 1 {name=L15_3 lab=g}
C {ics55_pr/nmod3p3_lp.sym} 0 880 0 0 {name=Mnm0_out0 w=10u l=6u nf=1 mr=1 m=1}
C {lab_pin.sym} 20 850 0 1 {name=L16_0 lab=amp}
C {lab_pin.sym} -20 880 0 0 {name=L16_1 lab=diode}
C {lab_pin.sym} 20 910 0 1 {name=L16_2 lab=g}
N 20 880 175 880 {}
C {lab_pin.sym} 175 880 0 1 {name=L16_3 lab=g}
C {ics55_pr/pmod3p3_lp.sym} 400 880 0 0 {name=Mdp1_p w=10u l=4u nf=1 mr=1 m=1}
C {lab_pin.sym} 420 910 0 1 {name=L17_0 lab=diode}
C {lab_pin.sym} 380 880 0 0 {name=L17_1 lab=inp}
C {lab_pin.sym} 420 850 0 1 {name=L17_2 lab=tail}
N 420 880 575 880 {}
C {lab_pin.sym} 575 880 0 1 {name=L17_3 lab=vdd}
C {ics55_pr/pmod3p3_lp.sym} 800 880 0 0 {name=Mdp1_n w=10u l=4u nf=1 mr=1 m=1}
C {lab_pin.sym} 820 910 0 1 {name=L18_0 lab=amp}
C {lab_pin.sym} 780 880 0 0 {name=L18_1 lab=inn}
C {lab_pin.sym} 820 850 0 1 {name=L18_2 lab=tail}
N 820 880 975 880 {}
C {lab_pin.sym} 975 880 0 1 {name=L18_3 lab=vdd}
C {ics55_pr/nmod3p3_lp.sym} 1200 880 0 0 {name=Mnm1_ref w=10u l=6u nf=1 mr=1 m=1}
C {lab_pin.sym} 1220 850 0 1 {name=L19_0 lab=diode}
C {lab_pin.sym} 1180 880 0 0 {name=L19_1 lab=diode}
C {lab_pin.sym} 1220 910 0 1 {name=L19_2 lab=g}
N 1220 880 1375 880 {}
C {lab_pin.sym} 1375 880 0 1 {name=L19_3 lab=g}
C {ics55_pr/nmod3p3_lp.sym} 0 1100 0 0 {name=Mnm1_out0 w=10u l=6u nf=1 mr=1 m=1}
C {lab_pin.sym} 20 1070 0 1 {name=L20_0 lab=amp}
C {lab_pin.sym} -20 1100 0 0 {name=L20_1 lab=diode}
C {lab_pin.sym} 20 1130 0 1 {name=L20_2 lab=g}
N 20 1100 175 1100 {}
C {lab_pin.sym} 175 1100 0 1 {name=L20_3 lab=g}
C {ics55_pr/nmod3p3_lp.sym} 400 1100 0 0 {name=Mupsw w=1u l=1u nf=1 mr=1 m=1}
C {lab_pin.sym} 420 1070 0 1 {name=L21_0 lab=up}
C {lab_pin.sym} 380 1100 0 0 {name=L21_1 lab=pos}
C {lab_pin.sym} 420 1130 0 1 {name=L21_2 lab=fb}
N 420 1100 575 1100 {}
C {lab_pin.sym} 575 1100 0 1 {name=L21_3 lab=g}
C {ics55_pr/nmod3p3_lp.sym} 800 1100 0 0 {name=Mupfb w=1u l=6u nf=1 mr=1 m=1}
C {lab_pin.sym} 820 1070 0 1 {name=L22_0 lab=diode}
C {lab_pin.sym} 780 1100 0 0 {name=L22_1 lab=diode}
C {lab_pin.sym} 820 1130 0 1 {name=L22_2 lab=up}
N 820 1100 975 1100 {}
C {lab_pin.sym} 975 1100 0 1 {name=L22_3 lab=g}
C {ics55_pr/nmod3p3_lp.sym} 1200 1100 0 0 {name=Mdnsw w=1u l=1u nf=1 mr=1 m=1}
C {lab_pin.sym} 1220 1070 0 1 {name=L23_0 lab=dn}
C {lab_pin.sym} 1180 1100 0 0 {name=L23_1 lab=negative}
C {lab_pin.sym} 1220 1130 0 1 {name=L23_2 lab=fb}
N 1220 1100 1375 1100 {}
C {lab_pin.sym} 1375 1100 0 1 {name=L23_3 lab=g}
C {ics55_pr/nmod3p3_lp.sym} 0 1320 0 0 {name=Mdnfb w=1u l=6u nf=1 mr=1 m=1}
C {lab_pin.sym} 20 1290 0 1 {name=L24_0 lab=amp}
C {lab_pin.sym} -20 1320 0 0 {name=L24_1 lab=diode}
C {lab_pin.sym} 20 1350 0 1 {name=L24_2 lab=dn}
N 20 1320 175 1320 {}
C {lab_pin.sym} 175 1320 0 1 {name=L24_3 lab=g}
C {ics55_pr/nmod3p3_lp.sym} 400 1320 0 0 {name=Mhyst w=4u l=1u nf=1 mr=1 m=1}
C {lab_pin.sym} 420 1290 0 1 {name=L25_0 lab=fb}
C {lab_pin.sym} 380 1320 0 0 {name=L25_1 lab=hys}
C {lab_pin.sym} 420 1350 0 1 {name=L25_2 lab=g}
N 420 1320 575 1320 {}
C {lab_pin.sym} 575 1320 0 1 {name=L25_3 lab=g}
C {ics55_pr/nmod3p3_lp.sym} 800 1320 0 0 {name=Mclear w=1u l=1u nf=1 mr=1 m=1}
C {lab_pin.sym} 820 1290 0 1 {name=L26_0 lab=amp}
C {lab_pin.sym} 780 1320 0 0 {name=L26_1 lab=enb}
C {lab_pin.sym} 820 1350 0 1 {name=L26_2 lab=g}
N 820 1320 975 1320 {}
C {lab_pin.sym} 975 1320 0 1 {name=L26_3 lab=g}
C {ics55_pr/pmod3p3_lp.sym} 1200 1320 0 0 {name=Mpre w=4u l=4u nf=1 mr=1 m=1}
C {lab_pin.sym} 1220 1350 0 1 {name=L27_0 lab=negative}
C {lab_pin.sym} 1180 1320 0 0 {name=L27_1 lab=bp}
C {lab_pin.sym} 1220 1290 0 1 {name=L27_2 lab=vdd}
N 1220 1320 1375 1320 {}
C {lab_pin.sym} 1375 1320 0 1 {name=L27_3 lab=vdd}
C {ics55_pr/nmod3p3_lp.sym} 0 1540 0 0 {name=Mgain w=10u l=6u nf=1 mr=1 m=1}
C {lab_pin.sym} 20 1510 0 1 {name=L28_0 lab=negative}
C {lab_pin.sym} -20 1540 0 0 {name=L28_1 lab=amp}
C {lab_pin.sym} 20 1570 0 1 {name=L28_2 lab=g}
N 20 1540 175 1540 {}
C {lab_pin.sym} 175 1540 0 1 {name=L28_3 lab=g}
C {ics55_pr/pmod3p3_lp.sym} 400 1540 0 0 {name=Mreset w=2u l=1u nf=1 mr=1 m=1}
C {lab_pin.sym} 420 1570 0 1 {name=L29_0 lab=negative}
C {lab_pin.sym} 380 1540 0 0 {name=L29_1 lab=en}
C {lab_pin.sym} 420 1510 0 1 {name=L29_2 lab=vdd}
N 420 1540 575 1540 {}
C {lab_pin.sym} 575 1540 0 1 {name=L29_3 lab=vdd}
C {ics55_pr/nmod3p3_lp.sym} 800 1540 0 0 {name=Mstagen w=2u l=0.5u nf=1 mr=1 m=1}
C {lab_pin.sym} 820 1510 0 1 {name=L30_0 lab=pos}
C {lab_pin.sym} 780 1540 0 0 {name=L30_1 lab=negative}
C {lab_pin.sym} 820 1570 0 1 {name=L30_2 lab=g}
N 820 1540 975 1540 {}
C {lab_pin.sym} 975 1540 0 1 {name=L30_3 lab=g}
C {ics55_pr/pmod3p3_lp.sym} 1200 1540 0 0 {name=Mstagep w=4u l=0.5u nf=1 mr=1 m=1}
C {lab_pin.sym} 1220 1570 0 1 {name=L31_0 lab=pos}
C {lab_pin.sym} 1180 1540 0 0 {name=L31_1 lab=negative}
C {lab_pin.sym} 1220 1510 0 1 {name=L31_2 lab=vdd}
N 1220 1540 1375 1540 {}
C {lab_pin.sym} 1375 1540 0 1 {name=L31_3 lab=vdd}
C {ics55_pr/nmod3p3_lp.sym} 0 1760 0 0 {name=Minvn w=2u l=0.5u nf=1 mr=1 m=1}
C {lab_pin.sym} 20 1730 0 1 {name=L32_0 lab=neg}
C {lab_pin.sym} -20 1760 0 0 {name=L32_1 lab=pos}
C {lab_pin.sym} 20 1790 0 1 {name=L32_2 lab=g}
N 20 1760 175 1760 {}
C {lab_pin.sym} 175 1760 0 1 {name=L32_3 lab=g}
C {ics55_pr/pmod3p3_lp.sym} 400 1760 0 0 {name=Minvp w=4u l=0.5u nf=1 mr=1 m=1}
C {lab_pin.sym} 420 1790 0 1 {name=L33_0 lab=neg}
C {lab_pin.sym} 380 1760 0 0 {name=L33_1 lab=pos}
C {lab_pin.sym} 420 1730 0 1 {name=L33_2 lab=vdd}
N 420 1760 575 1760 {}
C {lab_pin.sym} 575 1760 0 1 {name=L33_3 lab=vdd}
C {ics55_pr/nmod3p3_lp.sym} 800 1760 0 0 {name=Mbufn w=2u l=0.5u nf=1 mr=1 m=1}
C {lab_pin.sym} 820 1730 0 1 {name=L34_0 lab=out}
C {lab_pin.sym} 780 1760 0 0 {name=L34_1 lab=neg}
C {lab_pin.sym} 820 1790 0 1 {name=L34_2 lab=g}
N 820 1760 975 1760 {}
C {lab_pin.sym} 975 1760 0 1 {name=L34_3 lab=g}
C {ics55_pr/pmod3p3_lp.sym} 1200 1760 0 0 {name=Mbufp w=4u l=0.5u nf=1 mr=1 m=1}
C {lab_pin.sym} 1220 1790 0 1 {name=L35_0 lab=out}
C {lab_pin.sym} 1180 1760 0 0 {name=L35_1 lab=neg}
C {lab_pin.sym} 1220 1730 0 1 {name=L35_2 lab=vdd}
N 1220 1760 1375 1760 {}
C {lab_pin.sym} 1375 1760 0 1 {name=L35_3 lab=vdd}
