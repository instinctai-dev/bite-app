# Existing API (authoritative, do not change these files; adapt your code to them)
lib/theme/app_theme.dart: AppColors{orange,orangeDeep,orangeTint,orangeBorder,ink,body,muted,surface,field,border,mapBg,gold}, AppRadius{button,card,thumb,sheet} (doubles; use 999 literal for pills), AppText{display,h1,h2,title,body,small,label,button} (TextStyle, family 'Jakarta'; use .copyWith for size/color), AppGradients{wallet,avatar}, AppShadows{soft,card} (single BoxShadow), AppTheme.light.
lib/data/models.dart: Restaurant{name,cuisine,feeLabel,image,rating(double),minutes(int)}, Dish{name,description,price,image}, CartLine{dish,qty}, OrderStep(title,subtitle,time,{done,active}).
lib/data/mock_data.dart: burgerBarn, napoliSlice, sushiZen, greenBowl, restaurants, doubleSmash, crispyChicken, truffleFries, chocoShake, menuDishes, categories, orderSteps.
lib/state/cart.dart: money(double)->String; Cart extends ChangeNotifier {lines, add(Dish), remove(Dish), count, subtotal, discount, deliveryFee, serviceFee, total, Cart.seeded()}.
lib/main.dart: BiteApp, top-level `final Cart appCart = Cart.seeded();`. Import package:flutter/material.dart only.
No AppSpacing, no AppTextStyle, no AppRadius.pill exist. Never use them.
