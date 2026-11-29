from itertools import product
from random import Random
r=Random(3635)
pairs=triples=0
for _ in range(600):
    n=r.randrange(2,13)
    points=r.sample(range(2048),n)
    scale=[r.randrange(1,200) for _ in points]
    # Exact distances in units 1/2048, in [0,1].
    d=[[abs(x-y) for y in points] for x in points]
    F=[(2048*scale[i],)+tuple(scale[i]*v for v in d[i]) for i in range(n)]
    D=[[max(abs(a-b) for a,b in zip(A,B)) for B in F] for A in F]
    for i,j in product(range(n),repeat=2):
        assert max(abs(a-b) for a,b in zip(d[i],d[j]))==d[i][j]
        assert 0<=D[i][j]<=2048*max(scale[i],scale[j])
        assert (D[i][j]==0)==(i==j)
        pairs+=1
    for i,j,k in product(range(n),repeat=3):
        assert D[i][k]<=D[i][j]+D[j][k]
        triples+=1
print(f"{pairs} exact pair checks and {triples} triangle checks")
