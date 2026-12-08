# # Задача 1
# import pandas as pd
# series = pd.Series([10, 20, 30, 40, 50])
# print(series)
# # Задача 2
# import pandas as pd
# series = pd.Series(['Anna', 'Bob', 'Charlie'], index = [101, 102, 103])
# print(series)
# # Задача 3
# import pandas as pd
# temps = {'Mon': 20, 'Tue': 22, 'Wed': 19, 'Thu': 23, 'Fri': 24}
# series = pd.Series(temps, name ='Temperature')
# print(series)
# # Задача 4
# import pandas as pd
# series = pd.Series([120,80,150],index=['Apple','Banana','Orange'])
# print(series['Banana'])
# # Задача 5
# import pandas as pd
# series = pd.Series([1, 2, 3],index=['a', 'b', 'c'])
# print(series.values)
# print(series.index)