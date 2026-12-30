"""Comparator and monitor placement. Use ABBA placement for the matched pairs."""
from collections import defaultdict
from physical import Macro
from reference import design


def build():
    c=design()
    wide=c.name=='ics55_pvd'
    floor=64000 if wide else 49000
    m=Macro(c,273000 if wide else 198000,floor+130000)
    pairs=[d for d in c.parts if d.name.startswith(('Xdp','Xnm'))]
    order=[pairs[i] for i in (0,1,5,4,2,3,7,6)]
    others=[d for d in c.parts if len(d.pins)==4 and d not in pairs]
    x=4000
    for d in others[:7]+order+others[7:]: x=m.mos(d,x)
    groups=defaultdict(list)
    for d in c.parts:
        if d.model=='re_ppo_sab_3t': groups[d.name.rsplit('_',1)[0]].append(d)
    x=5000
    for group in groups.values(): x=m.string(group,x,floor)
    m.guard(floor-2500)
    m.save('build/physical',bus_y=35000)


if __name__=='__main__': build()
