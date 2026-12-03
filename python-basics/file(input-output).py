# # Задача 1
# t = open('d.txt', 'r')
# st1 = t.readline()
# st2 = ''
# a = ''
# for i in range(len(st1)-1):
#     if st1[i].isdigit() == False:
#         j = i
#         while st1[j+1].isdigit():
#             a += st1[j+1]
#             j+=1
#         st2 +=st1[i]*int(a)
#         a= ''
# print(st2)
# # Задача 2
# t = open('f.txt', 'r')
# a = []
# for line in t:
#     a += [i.lower() for i in line.split()]
# st = a[0]
# mx = a.count(a[0])
# for i in a:
#     if a.count(i)>mx:
#         mx = a.count(i)
#         st = i
#     elif a.count(i)==mx:
#         if st>i:
#             st = i
# print(st, mx)
# # Задача 3
# from statistics import mean
# t = open('h.txt', 'r')
# math = []
# phy = []
# rus = []
# res = []
# for line in t:
#     a = [i for i in line.strip().split(';')]
#     math.append(int(a[1]))
#     phy.append(int(a[2]))
#     rus.append(int(a[3]))
#     p =[int(a[1]),int(a[2]),int(a[3])]
#     res.append(mean(p))
# t.close()
# w = open('w.txt','w')
# for i in res:
#     w.write(str(i)+ '\n')
# w.write(str(mean(math)) +' '+ str(mean(phy)) +' '+ str(mean(rus)))
# w.close()