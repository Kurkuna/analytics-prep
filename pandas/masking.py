# # Задача 1
# import pandas as pd
# top_devs = df[(df.grade=='Senior') & (df.salary>150000)]
# # Задача 2
# import pandas as pd
# promo_items = df.query("category == 'Sale' or discount>50")
# # Задача 3
# import pandas as pd
# target_users = df.query("city.isin(@target_cities)")
# # Задача 4
# import pandas as pd
# medium_checks = df[df['total'].between(1000,2000)]
# # Задача 5
# max_price = 5000000
# import pandas as pd
# good_flats = df.query("rooms == 3 and price<@max_price")