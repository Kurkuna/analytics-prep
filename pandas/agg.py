# # Задача 1
# import pandas as pd
# med_salary = df.groupby('dept')['salary'].median()
# # Задача 2
# import pandas as pd
# price_stats = df.groupby('category')['price'].agg(['min', 'max'])
# # Задача 3
# import pandas as pd
# store_stats = df.groupby('store').agg({
#     'revenue': 'sum',
#     'visitors': 'mean'
# })
# # Задача 4
# import pandas as pd
# city_summary = df.groupby('city', as_index=False).agg(
#     total_sales = ('sales','sum'),
#     avg_rating = ('rating','mean')
# )
# # Задача 5
# import pandas as pd
# team_roster = df.groupby('team')['player'].agg(lambda x: ', '.join(x))