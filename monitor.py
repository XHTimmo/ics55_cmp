"""ngspice sweep and threshold metrology shared by CMP and PVD."""
import csv
import math
import os
import subprocess
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor

BUILD=Path.cwd()/'build'
LIB=Path(os.environ['MODEL']).resolve()
NG=os.environ.get('NGSPICE','ngspice')
CORNERS=('tt','ff','ss','fnsp','snfp')
RC=('typ','cbest','cworst','rcbest','rcworst')


def extracted(rc, full=False):
    suffix='.spice' if full else '.reduced.spice'
    return (BUILD/'physical'/(rc+suffix)).read_text().replace('\\$','zz').replace('$','zz')


def run(path, deck, circuit, stop, step, probes, corner='tt', temp=27, analog=False):
    dest=BUILD/path
    dest.mkdir(parents=True,exist_ok=True)
    (dest/'.spiceinit').write_text('set ngbehavior=hsa\nset num_threads=1\nsetseed 7781\n')
    mos,bjt,res=corner.split('_') if '_' in corner else (corner,'tt',corner if corner in ('tt','ff','ss') else 'tt')
    sections=[mos+'_mos',res+'_res']
    if analog: sections += [bjt+'_bjt',res+'_mom']
    lines=['ICS55 monitor']+[f".lib '{LIB}' {key}" for key in sections]
    lines.extend([deck,circuit,f'.temp {temp}', '.options method=gear reltol=1e-5 abstol=1e-13',
                  '.control','set wr_singlescale','set numdgt=12',f'tran {step}u {stop}u 0 {step}u',
                  'wrdata data '+probes,'quit','.endc','.end'])
    (dest/'test.cir').write_text('\n'.join(lines)+'\n')
    data=dest/'data'
    data.unlink(missing_ok=True)
    with (dest/'log').open('w') as f:
        result=subprocess.run([NG,'-b','test.cir'],cwd=dest,stdout=f,stderr=subprocess.STDOUT,timeout=1200 if analog else 300)
    log=(dest/'log').read_text(errors='replace').lower()
    if result.returncode or not data.exists() or any(s in log for s in ('error:', 'simulation(s) aborted','timestep too small')):
        raise ValueError(dest/'log')
    rows=[list(map(float,line.split())) for line in data.read_text().splitlines()]
    if not rows or abs(rows[-1][0]*1e6-stop)>.0001 or any(not math.isfinite(v) for r in rows for v in r):
        raise ValueError(data)
    for row in rows: row[0]*=1e6
    return rows


def crossings(rows, vdd, start, stop, index=2):
    edges=[]
    for a,b in zip(rows,rows[1:]):
        if (a[index]>=vdd/2)==(b[index]>=vdd/2): continue
        frac=(vdd/2-a[index])/(b[index]-a[index])
        when=a[0]+(b[0]-a[0])*frac
        if start<=when<stop:
            edges.append((b[index]>a[index],when,a[1]+(b[1]-a[1])*frac))
    return edges


def report(name,fn,cases):
    folder=BUILD/'reports'
    folder.mkdir(parents=True,exist_ok=True)
    path=folder/(name+'.csv')
    path.unlink(missing_ok=True)
    with ThreadPoolExecutor(int(os.environ.get('JOBS',8))) as pool:
        rows=[r for group in pool.map(fn,cases) for r in group]
    with path.open('w',newline='') as f:
        w=csv.DictWriter(f,rows[0],lineterminator='\n');w.writeheader();w.writerows(rows)
    failures=sum(bool(r['failures']) for r in rows)
    print(name,len(rows),'failures',failures,flush=True)
    if failures: raise SystemExit(1)
