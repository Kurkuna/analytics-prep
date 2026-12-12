# # Задача 1
# import pandas as pd
# missing_emails = df['email'].isna().sum()
# # Задача 2
# import pandas as pd
# df_clean = df.dropna(subset = ['phone'])
# # Задача 3
# import pandas as pd
# df['city'] = df['city'].fillna('Unknown')
# # Задача 4
# import pandas as pd
# median = df['salary'].median()
# df['salary'] = df['salary'].fillna(median)
# # Задача 5
# import pandas as pd
# df['temp'] = df['temp'].interpolate()