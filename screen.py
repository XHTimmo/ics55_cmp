"""Comparator ramp, step, disable and recovery screens."""
from itertools import product
import sys
from comparator import design
from monitor import CORNERS, RC, LIB, run, report, crossings, extracted
from mismatch import local_models, draw

C=design()


def sweep(path, deck, corner='tt', v=3.3, t=27, cm=1.0, hys=0):
    low,high=cm-.04,cm+.04
    left,right=cm-.02,cm+.02
    circuit=f'''Vdd rail 0 {v}
Vcm ref 0 {cm}
Vin signal 0 pwl(0 {left} 10u {left} 410u {right} 420u {right} 820u {left}
+ 825u {low} 830u {low} 830.01u {high} 840u {high} 840.01u {low} 850u {low} 850.01u {high})
Ven ctrl 0 pwl(0 0 1u 0 1.1u {v} 860u {v} 860.1u 0 870u 0 870.1u {v})
Xd rail 0 signal ref ctrl {'rail' if hys else '0'} out ics55_cmp
Cl out 0 100f'''
    rows=run(path,deck,circuit,880,.8,'v(signal) v(out) i(vdd)',corner,t)
    edges=crossings(rows,v,5,880)
    result=dict(corner=corner,vdd=v,temp_C=t,cm_V=cm,hys=hys,rise_mV='',fall_mV='',offset_mV='',window_mV='',
                delay_ns='',iq_uA='',off_nA='',failures='')
    if [r[0] for r in edges]!=[True,False,True,False,True,False,True]:
        return dict(result,failures='edges')
    rise,fall=[(e[2]-cm)*1000 for e in edges[:2]]
    delay=max((edges[i+2][1]-start-.005)*1000 for i,start in enumerate([830,840,850]))
    iq=max(-r[3]*1e6 for r in rows if 7<r[0]<10 or 416<r[0]<419)
    off=max(abs(r[3])*1e9 for r in rows if 867<r[0]<870)
    result.update(rise_mV=rise,fall_mV=fall,offset_mV=(rise+fall)/2,window_mV=rise-fall,
                  delay_ns=delay,iq_uA=iq,off_nA=off)
    checks=dict(offset=abs((rise+fall)/2)<=10,window=(2<=rise-fall<=20 if hys else abs(rise-fall)<=2),
                delay=0<delay<1000,iq=0<iq<25,disable=off<100 and rows[-1][2]>.9*v)
    return dict(result,failures=' '.join(k for k,test in checks.items() if not test))


if __name__=='__main__':
    target=sys.argv[1]
    if target=='pvt':
        cases=product(CORNERS,[3,3.6],[-40,27,125],[.6,1,1.4],[0,1])
        report(target,lambda p:[sweep('pvt/'+'_'.join(map(str,p)),C.cell().spice(),*p)],cases)
    elif target=='mc':
        defs=local_models(LIB,C)
        report(target,lambda seed:[dict(seed=seed,**sweep(f'mc/{seed}',draw(C,seed,defs),hys=1))],range(1,129))
    elif target=='post':
        report(target,lambda p:[dict(rc=p[0],**sweep(f'post/{p[0]}_{p[1]}',extracted(p[0]),hys=p[1]))],product(RC,[0,1]))
    else: raise ValueError(target)
