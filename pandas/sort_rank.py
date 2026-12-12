# # Задача 1
# import pandas as pd
# df_sorted = df.sort_values('price')
# # Задача 2
# import pandas as pd
# top_3 = df.sort_values(by='score', ascending = False).head(3)
# # Задача 3
# import pandas as pd
# df_multi = df.sort_values(by=['dept','salary'], ascending = [True, False])
# # Задача 4
# import pandas as pd
# df_cols = df.sort_index(axis=1)
# # Задача 5
# import pandas as pd
# df['place'] = df['points'].rank(ascending=False, method = 'min')