# # Задача 1
# import math
# print(2*float(input())*math.pi)
# # Задача 2
# import sys
# for i in sys.argv[1:]:
#     print(i,end=' ')
# # Задача 3
# import requests
# t = open('1.txt','r').readline().strip()
# a = requests.get(t)
# c=0
# for i in a.text.splitlines():
#     c+=1
# print(c)
# # Задача 4
# import requests
# t = open('1.txt','r').readline().strip()
# t = requests.get(t).text.strip()
# while t[:2] != 'We':
#     t = 'https://stepik.org/media/attachments/course67/3.6.3/'+t
#     t = requests.get(t).text.strip()
# print(t)