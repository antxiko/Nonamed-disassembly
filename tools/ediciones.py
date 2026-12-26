"""Compara las tres ediciones. Uso: ediciones.py <a.tsx> <b.cas>"""
import struct,sys,os
sys.path.insert(0,'tools')
def tsx(p):
    d=open(p,'rb').read(); i=10; out=[]
    while i<len(d):
        t=d[i]
        if t==0x4B: n=struct.unpack_from('<I',d,i+1)[0]; out.append(d[i+17:i+5+n]); i+=5+n
        elif t==0x35: i+=21+struct.unpack_from('<I',d,i+17)[0]
        elif t==0x32: i+=3+struct.unpack_from('<H',d,i+1)[0]
        else: raise SystemExit(hex(t))
    return out
def cas(p):
    d=open(p,'rb').read(); S=bytes.fromhex('1fa6debacc137d74'); i=[k for k in range(0,len(d),8) if d[k:k+8]==S]+[len(d)]
    return [d[i[k]+8:i[k+1]] for k in range(len(i)-1)]
o,t,c=tsx('nonamed.tsx'),tsx(sys.argv[1]),cas(sys.argv[2])
for b in (o,t,c):
    print([(len(x),x[10:16]) if len(x)<=24 else len(x) for x in b]); print(b[1].rstrip(b'\x1a\0'))
def run(x,y,org):
    r=[]
    for k in range(min(len(x),len(y))):
        if x[k]!=y[k]:
            if r and k-r[-1][1]<=3: r[-1][1]=k
            else: r.append([k,k])
    return [(hex(org+a),x[a:b+1].hex(' '),y[a:b+1].hex(' ')) for a,b in r]
for nm,b in (('t',t),('c',c)):
    for i in (3,5,7):
        n=struct.unpack_from('<HHH',o[i]); m=struct.unpack_from('<HHH',b[i]); L=n[1]-n[0]+1
        print('==',nm,i,[hex(q) for q in m],sum(p!=q for p,q in zip(o[i][6:6+L],b[i][6:6+L])))
        for z in run(o[i][6:6+L],b[i][6:6+L],n[0]): print('  ',*z,sep=' | ')
print('== t contra c')
for z in run(t[5][6:15107],c[5][6:15107],0x9bdc): print('  ',*z,sep=' | ')
os.makedirs('work/ed',exist_ok=True)
for n,b in (('t',t),('c',c)):
    open('work/ed/%s2.bin'%n,'wb').write(b[5][:15107])
