# Задача 1
n = int(input())
a = {}
for i in range(n):
    st = [i for i in input().split(';')]
    if st[0] not in a: a[st[0]] = []
    if st[2] not in a: a[st[2]] = []
    if int(st[1])>int(st[3]):
        a[st[0]] += ['w']
        a[st[2]] += ['l']
    elif int(st[1])==int(st[3]):
        a[st[0]] += ['n']
        a[st[2]] += ['n']
    else:
        a[st[0]] += ['l']
        a[st[2]] += ['w']
for i,j in a.items():
    print(i + ':',end = '')
    print(str(len(j)) + ' ' + str(j.count('w')) + ' ' + str(j.count('n')) + ' ' + str(j.count('l')) + ' ' + str(3*j.count('w') + j.count('n')))
# Задача 2
d = {}
st1 = input()
st2 = input()
for i in range(len(st1)):
    if st1[i] not in d:
        d[st1[i]] = []
    d[st1[i]] = st2[i]
rs1 = input()
rs2 = input()
rs1_n = ''
rs2_n = ''
for i in rs1:
    rs1_n+=d[i]

for h in rs2:
    for i,j in d.items():
        if(h==j): rs2_n+=i
print(rs1_n)
print(rs2_n)
# Задача 3
# s = set()
# res = set()
# n = int(input())
# for i in range(n):
#     s.add(input().lower())
# n2 = int(input())
# for i in range(n2):
#     a = [i.lower() for i in input().split()]
#     for j in a:
#         if j not in s:
#             res.add(j)
# print(*res, sep='\n')
# # Задача 4
# d = {}
# d['север'] = 0
# d['запад'] = 0
# d['юг'] = 0
# d['восток'] = 0
# n = int(input())
# for i in range(n):
#     a = [i for i in input().split()]
#     d[a[0]] = d[a[0]] + int(a[1])
# print(d['восток'] - d['запад'],d['север']-d['юг'])
# # Задача 5
# import statistics
# f = open('1.txt','r')
# d= {}
# for line in f:
#     a = [i for i in line.strip().split()]
#     if a[0] not in d:
#         d[a[0]]=[]
#     d[a[0]] += [int(a[2])]
# for i in range(1,12):
#     if str(i) in d:
#         print(i,statistics.mean(d[str(i)]))
#     else:
#         print(i,'-')