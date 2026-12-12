# # Задача 1
# import pandas as pd
# df['avg_score'] = df.groupby('class')['score'].transform('mean')
# # Задача 2
# import pandas as pd
# median_price = df.groupby('category')['price'].transform('median')
# df['price'] = df['price'].fillna(median_price)
# # Задача 3
# import pandas as pd
# big_branches = df.groupby('branch').filter(lambda x: len(x)>2)
# # Задача 4
# import pandas as pd
# top_depts = df.groupby('dept').filter(lambda x: x['sales'].sum()>500)
# # Задача 5
# import pandas as pd
# df['percent'] = df['sales'] / df.groupby('dept')['sales'].transform('sum') * 100