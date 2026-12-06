# # Задача 1
# def update_dictionary(d, key, value):
#     if key in d:
#         d[key].append(value)
#     else:
#         if key*2 in d:
#             d[key*2].append(value)
#         else:
#             d[key*2] = [value]
# # Задача 2
# dct = {}
# a = []
# for i in input().split():
#     a.append(i.lower())
# for i in a:
#     dct[i] = a.count(i)
# for i,j in dct.items():
#     print(i,j)
# # Задача 3
# n = int(input())
# st = {}
# for i in range(n):
#     t = int(input())
#     if t not in st:
#         st[t] = f(t)
#         print(st[t])
#     else:
#         print(st[t])