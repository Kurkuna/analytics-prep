# # Задача 1
# import pandas as pd
# total_expenses = df.groupby('category')['amount'].sum()
# # Задача 2
# import pandas as pd
# mean_temp = df.groupby(['city','season'])['temp'].mean()
# # Задача 3
# import pandas as pd
# flat_sales = df.groupby(['store', 'product'], as_index = False)['qty'].sum()
# # Задача 4
# import pandas as pd
# red_team = grouped.get_group('Red')
# # Задача 5
# import pandas as pd
# big_classes = 0
# for name, group_df in grouped:
#     if len(group_df)>1: big_classes+=1