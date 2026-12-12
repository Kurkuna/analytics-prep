# # Задача 1
# import pandas as pd
# df['total']  = df['price'] * df['quantity']
# # Задача 2
# import pandas as pd
# df['full_name'] = df['brand'] + ' ' + df['model']
# # Задача 3
# import pandas as pd
# new_columns = {
#     'Client ID': 'client_id',
#     'Total Spend ($)': 'total_spend'
# }
# df = df.rename(new_columns, axis = 1)
# # Задача 4
# import pandas as pd
# df['views'] = df['views'].astype(int)
# # Задача 5
# import pandas as pd
# df_clean = df.drop(['temp_id', 'ip_address'],axis=1)