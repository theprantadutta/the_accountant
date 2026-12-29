"""Joins a translator's six parts, checks them, and writes the ARB when clean.

    python tool/l10n/check.py es

Reads build/l10n/<language>/part1.json … part6.json (and store.json, if there).
"""
import json,re,sys,os,pathlib
ROOT=pathlib.Path(__file__).resolve().parents[2].as_posix(); W=ROOT+"/build/l10n"
sys.stdout.reconfigure(encoding='utf8')
L=sys.argv[1]; en=json.load(open(ROOT+'/lib/l10n/app_en.arb',encoding='utf8'))
want=[k for k in en if k[0]!='@']; got={}; bad=[]
for i in range(1,7):
    p=f'{W}/{L}/part{i}.json'
    if not os.path.exists(p): print('missing',p); continue
    got.update({k:v for k,v in json.load(open(p,encoding='utf8')).items() if not k.startswith('//')})
ph=lambda s:set(re.findall(r'(?<![A-Za-z0-9=_])\{\s*([A-Za-z_]\w*)\s*[,}]',s))
sel=lambda s:sorted(re.findall(r',\s*(plural|select)\s*,',s))
for k in want:
    if k not in got: bad.append(('MISSING',k)); continue
    a,b=en[k],got[k]
    if ph(a)!=ph(b): bad.append(('PLACEHOLDER',k,a,b))
    if sel(a)!=sel(b): bad.append(('ICU',k,a,b))
    if b.count('{')!=b.count('}'): bad.append(('BRACES',k,b))
    if 'plural,' in b or 'select,' in b:
        if 'other{' not in b: bad.append(('NO other{}',k,b))
    if a.count('\n')!=b.count('\n'): bad.append(('NEWLINES',k,a,b))
    if not b.strip() and a.strip(): bad.append(('EMPTY',k))
bad+=[('EXTRA',k) for k in got if k not in en]
same=[k for k in want if got.get(k)==en[k]]
print(len(got),'of',len(want),'| problems',len(bad),'| same as English',len(same),f'(limit {int(len(want)*.12)})')
for b in bad[:60]: print(b)
long=[(k,en[k],got[k]) for k in want if k in got and len(en[k])<=16 and len(got[k])>len(en[k])*2+4]
print('LONG short labels (shorten where you can):',len(long)); [print('  ',x) for x in long[:60]]
if not bad:
    o={'@@locale':L}; o.update((k,got[k]) for k in want if k!='@@locale')
    open(f'{ROOT}/lib/l10n/app_{L}.arb','w',encoding='utf8',newline='\n').write(json.dumps(o,ensure_ascii=False,indent=2)+'\n'); print('WROTE arb')
for f,lim in ((f'{W}/{L}/store.json',(30,80,4000)),):
    if os.path.exists(f):
        s=json.load(open(f,encoding='utf8'))
        for k,m in zip(('title','short','full'),lim): print('store',k,len(s[k]),'/',m,'OVER' if len(s[k])>m else 'ok')
