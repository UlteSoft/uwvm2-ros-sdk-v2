"""The three RSI Ethernet layouts published with the KUKA external-control SDK."""
import math
import re
LAYOUTS=('standard','gpio','external')
AXES=('A1','A2','A3','A4','A5','A6')
EXTERNAL=('E1','E2','E3','E4','E5','E6')
NUMBER=re.compile(r'[+-]?(?:\d+(?:\.\d*)?|\.\d+)(?:[eE][+-]?\d+)?',re.ASCII)
ATTR=re.compile(r'''\s+(\w+)\s*=\s*(["'])(.*?)\2''',re.ASCII)
def number(v):
    s=str(v)
    if not NUMBER.fullmatch(s) or not math.isfinite(float(s)):raise ValueError('invalid finite RSI value')
    return float(s)
def integer(v):
    s=str(v)
    if not re.fullmatch(r'[0-9]+',s) or int(s)>=1<<64:raise ValueError('invalid RSI unsigned integer')
    return int(s)
def flag(v):
    if v not in ('TRUE','FALSE','0','1',False,True):raise ValueError('invalid RSI GPIO flag')
    return v in ('TRUE','1',True)
def specification(layout,command):
    if layout not in LAYOUTS:raise ValueError('unrecognized RSI layout')
    fields=({'Stop':None,'AK':AXES} if command else {'RIst':tuple('XYZABC'),'AIPos':AXES,'EIPos':EXTERNAL,'Delay':('D',)})
    if command and layout=='external':fields['EK']=('E1',)
    if layout=='gpio':fields['GPIO']=('01',) if command else ('01','02')
    fields['IPOC']=None
    return fields
def check(layout,command,value):
    spec=specification(layout,command)
    if not isinstance(value,dict) or set(value)-set(spec) or set(spec)-set(value)-({'EIPos'} if not command and layout!='external' else set()):raise ValueError('incorrect RSI elements')
    out={}
    for key,attrs in spec.items():
        if key not in value:continue
        v=value[key]
        if attrs is None:
            if key=='Stop' and str(v) not in ('0','1','True','False'):raise ValueError('invalid RSI stop flag')
            out[key]=int(v) if key=='Stop' else integer(v)
        else:
            if not isinstance(v,dict) or set(attrs)!=set(v):raise ValueError('incorrect RSI attributes for '+key)
            read=integer if key=='Delay' else flag if key=='GPIO' else number
            out[key]={a:read(v[a]) for a in attrs}
    return out
def decode(layout,command,raw):
    if not 0<len(raw)<=1023:raise ValueError('RSI frame exceeds receiver capacity')
    root,label=('Sen','KROSHU') if command else ('Rob','KUKA')
    text=bytes(raw).decode('ascii').strip()
    m=re.fullmatch(r'<'+root+r'''\s+(?:Type|TYPE)\s*=\s*(["'])'''+label+r'\1\s*>(.*?)</'+root+'>',text,re.S)
    if not m:raise ValueError('incorrect RSI root')
    body=m[2].strip();data={}
    while body:
        child=re.match(r'<(IPOC|Stop)\s*>([0-9]+)</\1>|<(\w+)((?:\s+\w+\s*=\s*(?:"[^"]*"|\'[^\']*\'))*)\s*/>',body,re.ASCII)
        if not child:raise ValueError('invalid RSI child element')
        key=child[1] or child[3]
        if key in data:raise ValueError('repeated RSI element')
        if child[1]:data[key]=child[2]
        else:
            attrs=ATTR.findall(child[4]);data[key]={a:v for a,q,v in attrs}
            if len(data[key])!=len(attrs):raise ValueError('repeated RSI attribute')
        body=body[child.end():].strip()
    return check(layout,command,data)
def encode(layout,command,values):
    if isinstance(values,(bytes,memoryview,bytearray)):
        raw=bytes(values);decode(layout,command,raw);return raw
    normalized=check(layout,command,values);root,label=('Sen','KROSHU') if command else ('Rob','KUKA')
    tags=[]
    for k,v in normalized.items():
        if not isinstance(v,dict):tags.append('<{}>{}</{}>'.format(k,v,k));continue
        tags.append('<'+k+''.join(' {}="{}"'.format(a,int(n) if isinstance(n,bool) else n) for a,n in v.items())+'/>')
    raw=('<'+root+' Type="'+label+'">'+''.join(tags)+'</'+root+'>').encode('ascii')
    if len(raw)>1023:raise ValueError('RSI frame exceeds receiver capacity')
    return raw
