# # Задача 1
# sm = int(input())
# kv = sm**2
# while sm !=0:
#     i = int(input())
#     sm+=i
#     kv+=i**2
# print(kv)
# # Задача 2
# n = int(input())
# a = [x for i in range(1, n + 1) for x in [i] * i]
# print(*a[:n])
# # Задача 3
# lst = [int(i) for i in input().split()]
# x = int(input())
# a = []
# for i in range(len(lst)):
#     if lst[i]==x: a.append(i)
# if len(a)>0: print(*a)
# else: print('Отсутствует')
# # Задача 4
# st = input().split()
# b=[]
# while st[0]!='end':
#     a = [int(i) for i in st]
#     b.append(a)
#     st = input().split()
#
# c=[len(b[i])*[0] for i in range(len(b))]
#
# for i in range(0,len(b)):
#     for j in range(0,len(b[i])):
#         r = b[i][(j + 1) % len(b[i])]
#         l = b[i][(j - 1) % len(b[i])]
#         u = b[(i - 1) % len(b)][j]
#         d = b[(i + 1) % len(b)][j]
#         c[i][j] = r + l + u +d
# for i in range(0,len(b)):
#     for j in range(0,len(b[i])):
#         print(c[i][j], end = ' ')
#     print()
# # Задача 5
# n = int(input())
# s = 1
# a = [[0] * n for i in range(n)]
# top = 0
# left = 0
# bottom = n-1
# right = n-1
# while top<= bottom and left<=right:
#     for i in range(left,right+1):
#         a[top][i] = s
#         s+=1
#     top+=1
#     for i in range(top,bottom+1):
#         a[i][right] = s
#         s+=1
#     right-=1
#     for i in range(right,left-1,-1):
#         a[bottom][i] = s
#         s+=1
#     bottom-=1
#     for i in range(bottom,top-1,-1):
#         a[i][left] = s
#         s+=1
#     left+=1
# for i in range(len(a)):
#     print(*a[i])