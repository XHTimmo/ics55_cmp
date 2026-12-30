"""Continuous-time OD33 comparator. Pin names are local to the caller."""
from analoglib import Params
from circuit import Circuit
from regulator import mos


def inverter(c, label, a, y):
    mos(c,label+'n',f'{y} {a} g g','n',2,.5)
    mos(c,label+'p',f'{y} {a} vdd vdd','p',4,.5)


def core(c, inp='inp', inn='inn', hyst='hys', copies=2, strength=1):
    inverter(c,'dis','en','enb')
    c.use('bias','pmos_mirror','bp tail vdd vdd',Params(wp_um=4,length_um=4,mirror_ratio=2))
    c.string('bias','bp','foot','g',6,125)
    mos(c,'enable','foot en g g','n',3,1)
    mos(c,'sleep','bp en vdd vdd','p',2,1)
    for i in range(copies):
        c.use(f'dp{i}','pmos_diffpair',f'{inp} {inn} diode amp tail vdd',Params(wp_um=10,length_um=4))
        c.use(f'nm{i}','nmos_mirror','diode amp g g',Params(wn_um=10,length_um=6))
    # Select one weak mirrored leg to reinforce the current decision.
    for label,drain,control in [('up','diode','pos'),('dn','amp','negative')]:
        mos(c,label+'sw',f'{label} {control} fb g','n',1,1)
        mos(c,label+'fb',f'{drain} diode {label} g','n',strength,6)
    mos(c,'hyst',f'fb {hyst} g g','n',4,1)
    mos(c,'clear','amp enb g g','n',1,1)
    mos(c,'pre','negative bp vdd vdd','p',4,4)
    mos(c,'gain','negative amp g g','n',10,6)
    mos(c,'reset','negative en vdd vdd','p',2,1)
    inverter(c,'stage','negative','pos')
    inverter(c,'inv','pos','neg')
    inverter(c,'buf','neg','out')


def design(**params):
    c=Circuit('ics55_cmp','vdd g inp inn en hys out')
    core(c,**params)
    return c


if __name__=='__main__': design().write('views')
