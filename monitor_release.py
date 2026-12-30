"""Public report checks and restricted physical delivery for monitor IPs."""
import csv
import hashlib
import json
import re
import sys
import tarfile
import tempfile
import xml.etree.ElementTree as ET
from pathlib import Path
from reference import design

C=design()
PVD=C.name=='ics55_pvd'
B=Path('build')
PHY=B/'physical'
RC={'typ','cbest','cworst','rcbest','rcworst'}


def require(value, message):
    if not value: raise ValueError(message)


def sha(path): return hashlib.sha256(path.read_bytes()).hexdigest()


def check(folder,chain=False):
    files = dict(pvt=360,mc=512,post=40) if PVD else dict(pvt=180,mc=128,post=10)
    if chain: files['chain']=144
    for name,n in files.items():
        with (folder/(name+'.csv')).open() as f: rows=list(csv.DictReader(f))
        require(len(rows)==n and not any(r['failures'] for r in rows),name)
        for r in rows:
            if PVD:
                from detector import UP, DOWN
                i=int(r['pls'])
                a,b=float(r['rise_V']),float(r['fall_V'])
                require(a>b and abs(a-UP[i])<=.060 and abs(b-DOWN[i])<=.060,r)
                require(0<float(r['supply_uA'])<25,r)
            else:
                h=float(r['window_mV'])
                require(2<=h<=20 if int(r['hys']) else abs(h)<=2,r)
                require(abs(float(r['offset_mV']))<=10 and 0<float(r['delay_ns'])<1000,r)
                require(0<float(r['iq_uA'])<25 and float(r['off_nA'])<100,r)
        require(len({tuple(r.get(k) for k in ('seed','rc','corner','temp_C','vdd','cm_V','hys','pls')) for r in rows})==n,name)
        if name=='mc': require({int(r['seed']) for r in rows}==set(range(1,65 if PVD else 129)),name)
        if name=='post': require({r['rc'] for r in rows}==RC,name)
        if PVD: require({int(r['pls']) for r in rows}==set(range(8)),name)
    for name in ('connectivity','reduced'):
        with (folder/(name+'.csv')).open() as f: rows=list(csv.DictReader(f))
        require(len(rows)==5 and {r['corner'].split('.')[0] for r in rows}==RC,name)
        for row in rows:
            require(int(row['devices'])==len(C.parts) and int(row['nets'])==(54 if PVD else 24),row)
    meta=json.loads((folder/'physical.json').read_text())
    require(meta['schematic_sha256']==sha(Path('views')/(C.name+'.sp')),'schematic hash')
    require(meta['erc']==(23 if PVD else 0) and meta['lvs']=='match','physical summary')
    print('PASS',C.name,files)


def offline():
    with tempfile.TemporaryDirectory() as work:
        C.write(work)
        for path in Path(work).rglob('*'):
            if path.is_file(): require(path.read_bytes()==(Path('views')/path.relative_to(work)).read_bytes(),path)
    blackbox=Path('rtl',C.name+'.v').read_text().split('module '+C.name+'(')[1].split(')')[0]
    ports=re.sub(r'\b(?:inout|output|input|wire)\b','',blackbox)
    require(tuple(p.strip().lstrip('\\') for p in ports.split(','))==C.ports,'port order')
    check(Path('reports'),PVD)


def package():
    folder=B/'reports'
    require((PHY/'core.spice').read_text()==C.cell().spice(),'physical source')
    for k,n in [('drc',629),('ant',28)]:
        require(not ET.parse(PHY/(k+'.lyrdb')).findall('.//item'),k)
        require(f'{n} rules executed, 0 failed' in (PHY/(k+'.log')).read_text(),k)
    require('Congratulations! Netlists match' in (PHY/'lvs.log').read_text(),'LVS')
    erc=ET.parse(PHY/'lvs.erc.lyrdb').findall('.//item')
    require(all('GROUND && !POWER NOFLOAT' in r.findtext('category') for r in erc),'Review ERC')
    meta=json.loads((PHY/'placement.json').read_text())
    record=dict(schematic_sha256=sha(PHY/'core.spice'),gds_sha256=sha(PHY/'core.gds'),
                width_um=meta['width']/1000,height_um=meta['height']/1000,drc_rules=629,
                ant_rules=28,lvs='match',erc=len(erc),devices=len(C.parts))
    (folder/'physical.json').write_text(json.dumps(record,indent=2)+'\n')
    for name in ('connectivity.csv','reduced.csv'):
        (folder/name).write_text((PHY/name).read_text())
    check(folder)
    paths=[PHY/p for p in ('core.gds','core.spice','core.cdl','ports.json','placement.json',
                           C.name+'.lef',C.name+'.lib','drc.lyrdb','ant.lyrdb','lvs.lvsdb','lvs.erc.lyrdb')]
    paths+=[PHY/(k+ext) for k in sorted(RC) for ext in ('.spice','.reduced.spice')]
    paths+=[folder/name for name in ('physical.json','connectivity.csv','reduced.csv','pvt.csv','mc.csv','post.csv')]
    manifest=B/'SHA256SUMS'
    manifest.write_text(''.join(f'{sha(p)}  {p.relative_to(B)}\n' for p in paths))
    dest=B/(C.name+'-'+Path('VERSION').read_text().strip()+'-internal.tar.gz')
    with tarfile.open(dest,'w:gz') as tar:
        for p in paths+[manifest]: tar.add(p,arcname=str(p.relative_to(B)))
    with tarfile.open(dest) as tar:
        for p in paths: require(tar.extractfile(str(p.relative_to(B))).read()==p.read_bytes(),p)
    print(dest,sha(dest))


if __name__=='__main__':
    {'test':offline,'package':package,'chain':lambda: check(B/'reports',True)}[sys.argv[1]]()
