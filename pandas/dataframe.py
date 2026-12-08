# # Задача 1
# import pandas as pd
# data = {
#     'Name': ['Alice', 'Bob', 'Charlie'],
#     'Salary': [50000, 60000, 55000],
#     'Job': ['Junior', 'Senior', 'Middle']
# }
# df = pd.DataFrame(data)
# print(df)
# # Задача 2
# import pandas as pd
# data = [
#     {'id': 1, 'login': 'user1', 'active': True},
#     {'id': 2, 'login': 'user2'},
#     {'id': 3, 'login': 'user3', 'active': False}
#     ]
# df = pd.DataFrame(data)
# print(df)
# # Задача 3
# import pandas as pd
# scores = [
#     [4, 5],
#     [3, 4],
#     [5, 5]
# ]
# df = pd.DataFrame(scores,columns = ['Math','Physics'],index = ['Ivan', 'Maria', 'Oleg'])
# print(df)
# # Задача 4
# import pandas as pd
# data = {
#     'A': [1, 2, 3],
#     'B': [4, 5, 6]
# }
# df = pd.DataFrame(data)
# print(df.shape)
# print(df.columns)
# # Задача 5
# import pandas as pd
# data = {
#     'ID': [100, 101],
#     'Paid': [True, False],
#     'Name': ['X', 'Y'],
# }
# df = pd.DataFrame(data)
# print(df.dtypes)