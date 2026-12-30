* ICS55
.subckt ics55_cmp vdd g inp inn en hys out
Xdisn enb en g g nmod3p3_lp w=2u l=0.5u nf=1 mr=1
Xdisp enb en vdd vdd pmod3p3_lp w=4u l=0.5u nf=1 mr=1
Xbias_ref bp bp vdd vdd pmod3p3_lp w=4u l=4u nf=1 mr=1
Xbias_out0 tail bp vdd vdd pmod3p3_lp w=4u l=4u nf=1 mr=1
Xbias_out1 tail bp vdd vdd pmod3p3_lp w=4u l=4u nf=1 mr=1
XRbias_0 bp bias_1 g re_ppo_sab_3t w=0.6u l=125u mr=1 flag_cc=1
XRbias_1 bias_1 bias_2 g re_ppo_sab_3t w=0.6u l=125u mr=1 flag_cc=1
XRbias_2 bias_2 bias_3 g re_ppo_sab_3t w=0.6u l=125u mr=1 flag_cc=1
XRbias_3 bias_3 bias_4 g re_ppo_sab_3t w=0.6u l=125u mr=1 flag_cc=1
XRbias_4 bias_4 bias_5 g re_ppo_sab_3t w=0.6u l=125u mr=1 flag_cc=1
XRbias_5 bias_5 foot g re_ppo_sab_3t w=0.6u l=125u mr=1 flag_cc=1
Xenable foot en g g nmod3p3_lp w=3u l=1u nf=1 mr=1
Xsleep bp en vdd vdd pmod3p3_lp w=2u l=1u nf=1 mr=1
Xdp0_p diode inp tail vdd pmod3p3_lp w=10u l=4u nf=1 mr=1
Xdp0_n amp inn tail vdd pmod3p3_lp w=10u l=4u nf=1 mr=1
Xnm0_ref diode diode g g nmod3p3_lp w=10u l=6u nf=1 mr=1
Xnm0_out0 amp diode g g nmod3p3_lp w=10u l=6u nf=1 mr=1
Xdp1_p diode inp tail vdd pmod3p3_lp w=10u l=4u nf=1 mr=1
Xdp1_n amp inn tail vdd pmod3p3_lp w=10u l=4u nf=1 mr=1
Xnm1_ref diode diode g g nmod3p3_lp w=10u l=6u nf=1 mr=1
Xnm1_out0 amp diode g g nmod3p3_lp w=10u l=6u nf=1 mr=1
Xupsw up pos fb g nmod3p3_lp w=1u l=1u nf=1 mr=1
Xupfb diode diode up g nmod3p3_lp w=1u l=6u nf=1 mr=1
Xdnsw dn negative fb g nmod3p3_lp w=1u l=1u nf=1 mr=1
Xdnfb amp diode dn g nmod3p3_lp w=1u l=6u nf=1 mr=1
Xhyst fb hys g g nmod3p3_lp w=4u l=1u nf=1 mr=1
Xclear amp enb g g nmod3p3_lp w=1u l=1u nf=1 mr=1
Xpre negative bp vdd vdd pmod3p3_lp w=4u l=4u nf=1 mr=1
Xgain negative amp g g nmod3p3_lp w=10u l=6u nf=1 mr=1
Xreset negative en vdd vdd pmod3p3_lp w=2u l=1u nf=1 mr=1
Xstagen pos negative g g nmod3p3_lp w=2u l=0.5u nf=1 mr=1
Xstagep pos negative vdd vdd pmod3p3_lp w=4u l=0.5u nf=1 mr=1
Xinvn neg pos g g nmod3p3_lp w=2u l=0.5u nf=1 mr=1
Xinvp neg pos vdd vdd pmod3p3_lp w=4u l=0.5u nf=1 mr=1
Xbufn out neg g g nmod3p3_lp w=2u l=0.5u nf=1 mr=1
Xbufp out neg vdd vdd pmod3p3_lp w=4u l=0.5u nf=1 mr=1
.ends ics55_cmp
