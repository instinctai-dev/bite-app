# Bite - Flutter app build spec

You are implementing a Flutter app that reproduces an approved UI design. The design is final:
match it closely. Do not invent new screens, colours, copy or layouts.

## Reference material (read these first)

- `design/1_onboarding-b3b376c7.png` ... `design/6_profile-cc947966.png` - the six finished
  screens at 2x (780x1688, i.e. 390x844 logical). **Look at every one of them before writing
  code.** They are the source of truth for layout, spacing, colour and copy.
- `assets/img/*.png` - the photography already cropped out of the design, ready to use.
- `assets/fonts/PlusJakartaSans-*.ttf` - the typeface (family name `Jakarta`, weights 400-800),
  already declared in `pubspec.yaml`.

## Hard requirements

1. Pure Flutter SDK. No third-party packages (no google_fonts, no provider, no flutter_svg,
   no go_router). State via `ChangeNotifier` + `AnimatedBuilder`/`ValueListenableBuilder`.
2. `flutter analyze` must report **no issues**. `flutter build web` must succeed.
3. Every screen scrolls where the design implies content below the fold; nothing may overflow
   (no yellow/black overflow stripes) at 390x844.
4. Use the real assets. No placeholder grey boxes, no network images.
5. Text styles, colours and radii come from one place: `lib/theme/app_theme.dart`.
6. All copy is English, exactly as in the screenshots (including prices, ratings, times).

## Design tokens (measured from the design)

```
orange        #FF6A1A   primary buttons, active nav, accents
orangeDeep    #FF4D00   end of wallet gradient
orangeTint    #FFF6EE   promo strip / rating pill background
orangeBorder  #FFD9C2   outline buttons, dashed promo border
ink           #12141A   headings, dark chip fill
body          #6B7280   secondary text
muted         #9CA3AF   labels, placeholders
surface       #FFFFFF   cards
canvas        #FFFFFF   page background
field         #F5F6F8   search field, info tiles, icon tiles, steppers
border        #EEF0F3   hairline borders / dividers
mapBg         #E8E5DD   tracking map ground
gold          #F5B301   star icons, "WEEKEND DEAL" label
```

Radii: buttons 16, cards 20, image thumbs 14, chips/pills 999, sheets 28 (top corners).
Spacing: page padding 20 horizontal; section gap 24; card padding 16.
Type (logical px): display 34/800, h1 28/800, h2 24/800, title 17/700, body 14/500,
small 13/500, label 11/600 +0.8 letter-spacing.

## Files to produce

```
lib/main.dart                     MaterialApp, theme, home = OnboardingScreen, routes
lib/theme/app_theme.dart          colours, text styles, ThemeData
lib/data/models.dart              Restaurant, Dish, CartLine, OrderStep
lib/data/mock_data.dart           all copy/data seen in the design
lib/state/cart.dart               Cart extends ChangeNotifier (add, remove, setQty, totals)
lib/widgets/primary_button.dart   orange pill button, optional trailing text, optional onTap
lib/widgets/bottom_nav.dart       4-tab bar (Home, Search, Orders, Profile)
lib/widgets/restaurant_card.dart  photo + rating pill + name + meta
lib/widgets/dish_row.dart         64px thumb, title, desc, price, orange + button
lib/widgets/qty_stepper.dart      - n +
lib/widgets/section_header.dart   title + optional "See all"
lib/screens/onboarding_screen.dart
lib/screens/home_screen.dart
lib/screens/restaurant_screen.dart
lib/screens/checkout_screen.dart
lib/screens/tracking_screen.dart
lib/screens/profile_screen.dart
lib/screens/search_screen.dart    simple search list, same styling (tab only)
lib/screens/orders_screen.dart    order history list, same styling (tab only)
```

## Screen specs

### 1. Onboarding (`1_onboarding`)
Full-bleed `hero_dark` photo filling the screen, `BoxFit.cover`, with a vertical gradient from
transparent (top 35%) to near-black (bottom) over it. Top-left: "Bite" (28/800 white) with an
orange dot 8px right of the wordmark. Centred-left column near the bottom:
glass pill `★ 4.9  ·  12k+ happy eaters` (white 12% fill, white 25% border, gold star 12px);
headline `Your favorite food,\ndelivered in 30 min.` (34/800 white, "30 min." in orange);
subtitle `Order from 500+ local restaurants and track\nyour rider live, from kitchen to door.`
(15/500, white 75%, 1.5 line height); `Get started` primary button (56 high, full width);
`Already have an account? Sign in` (14/500 white70 with "Sign in" 700 white).
Tap: Get started / Sign in -> Home.

### 2. Home (`2_home`)
White page. Header row: pin icon (orange) + column `Deliver to` (13/500 muted) /
`Maadi, Cairo ▾` (17/700 ink); right: 44px circle avatar, orange gradient, "MG" 15/700 white.
Search field: 52 high, `field` fill, radius 16, search icon muted, `Search dishes or restaurants`.
Chip row (horizontal scroll): `All` active (ink fill, white 14/600); `Burgers`, `Pizza`, `Sushi`,
`Healthy` (white fill, `border` outline, ink text).
Promo banner: 200 high, radius 20, `promo_pizza` cover, dark gradient from left; inside left
column: `WEEKEND DEAL` (11/700 gold, letter-spacing 1.2); `50% off your\nfirst order`
(24/800 white); `Up to $10 back on any restaurant` (13/500 white80); white `Order now` pill
(40 high, ink 14/700, radius 12).
`Popular near you` section header with orange `See all` (14/600). 2-column grid, 12 gap,
cards: photo 4:3 rounded 18 top, rating pill bottom-left inside photo (`★ 4.8 · 25 min`,
white fill, 12/600 ink, radius 999), name 16/700, meta 13/500 body. Data: Burger Barn
(Burgers · $1.99 fee, 4.8, 25 min, card_burger), Napoli Slice (Pizza · Free delivery, 4.7,
30 min, card_pizza), Sushi Zen (Japanese · $2.49 fee, 4.9, 20 min, card_sushi), Green Bowl
(Healthy · Free delivery, 4.6, 15 min, card_salad).
Bottom nav fixed. Tapping a card -> Restaurant screen.

### 3. Restaurant (`3_restaurant`)
Hero `restaurant_hero` 300 high at the top; white circular back button (left) and heart
(right) floating over it, 44px, white 92% fill. Content in a white sheet with 28px top radius
pulled 24px over the hero:
title `Burger Barn` (26/800) with a rating pill on the right (`orangeTint` fill, radius 14,
`★ 4.8` 15/800 orange over `320+` 11/500 muted); subtitle `Burgers · Fast food · Maadi` (14/500 body).
Row of three info tiles (`field`, radius 16, 12 padding): `25-35 min`/`Delivery`, `$1.99`/`Fee`,
`Free`/`Over $20` (value 15/700 ink, label 12/500 muted).
Tabs: `Popular` (ink 15/700, 3px orange underline), `Burgers`, `Sides`, `Drinks` (15/600 muted).
Dish rows (dish_smash, dish_chicken, dish_fries, dish_shake):
`Double Smash Burger` / `Two beef patties, cheddar, pickles, house sauce` / `$11.50`,
`Crispy Chicken Burger` / `Buttermilk chicken, slaw, spicy mayo` / `$9.90`,
`Truffle Loaded Fries` / `Parmesan, herbs, truffle aioli` / `$5.50`,
`Chocolate Shake` / `Thick shake, dark chocolate, whipped cream` / `$4.75`.
Each row: 64px rounded thumb, title 16/700, desc 13/500 body (max 2 lines), price 15/700,
orange 36x36 rounded-12 `+` button that adds to the cart.
Sticky bottom bar (white, top hairline, safe-area padding): primary button, 56 high,
`View cart · N items` on the left and the total on the right (white 16/700). Disabled-looking
state when the cart is empty (`0 items`) is fine; tapping goes to Checkout.

### 4. Checkout (`4_checkout`)
Back button + `Checkout` (24/800). Card (`border`, radius 20) with `DELIVER TO` label
(11/600 muted, letter-spacing 1), pin icon tile (44px, `orangeTint`, orange pin),
`Home` (16/700), `24 El Nasr St, Maadi, Cairo` (13/500 body), orange `Change` (14/700).
`YOUR ORDER` label. One row per cart line: 56px thumb, name 15/700, unit price 13/500 body,
qty stepper (`field` fill, radius 12, 34 high, `-` / count 15/700 / `+`).
Promo row: dashed `orangeBorder` border, `orangeTint` fill, radius 14, tag icon,
`SAVE10 applied · you save $3.30` (13/600 orange), chevron.
Totals: `Subtotal`, `Delivery fee`, `Service fee` (13/500 body label, 13/600 ink value),
dashed divider, `Total` 18/800 with the amount. Payment card: navy `VISA` badge (rounded 8,
white 11/800), `Visa •••• 4242` (15/700), `Expires 09/28` (12/500 muted), orange `Edit`.
Sticky bottom: primary button `Place order` + total, 56 high. Tap -> Tracking.

Cart maths: subtotal = sum of unit price x qty; delivery 1.99; service 0.99; discount 10% of
subtotal capped at 3.30 (show `you save $3.30` when it applies); total = subtotal + fees - discount.
Start the cart with the design's state: Double Smash Burger x2, Truffle Loaded Fries x1,
Chocolate Shake x1 (subtotal 33.25, total 36.23) so the checkout screen matches the design.

### 5. Tracking (`5_tracking`)
Map area fills the top ~55%: `mapBg` ground, a grid of roads (white 1-2px lines / 24px blocks,
a few wider 40px avenues), street labels `El Nasr St` and `Road 9` (12/500, 60% ink).
Route: orange stroke 5 wide, rounded caps, drawn as a curved path (CustomPainter) from a black
start dot (12px) up to an orange end dot (16px) with a white ring; a 44px white-ringed orange
circle with a scooter glyph sits at 45% along the route.
Floating card at the top (white, radius 20, soft shadow, 16 padding): `ORDER #4821 · ON THE WAY`
(11/600 muted, letter-spacing 1); `Arriving in ` (24/800 ink) + `12 min` (24/800 orange);
progress bar (6 high, radius 999, orange fill 62%, `field` track); labels `Preparing`,
`Picked up`, `At your door` (11/500 muted).
Bottom sheet (white, 28 top radius, 20 padding): drag handle 40x4 `border`;
courier row: 52px orange circle `OH` 16/800 white, `Omar H.` 17/700, `Honda · 4821 · ★ 4.9`
(13/500 body), circular call button (`field`) and circular orange chat button, both 44px;
timeline of four steps with a 2px connector (orange above the active step, `border` below):
`Order confirmed` / `Burger Barn · 9:12 PM` / 9:12, `Food ready` / `Packed and handed to Omar` /
9:26, `On the way` / `2.1 km left · 12 min` / `now`, `Delivered` / `Estimated 9:48 PM` / 9:48.
Step dots: done = 20px orange fill with white check, active = 20px orange ring with 8px orange
dot, pending = 20px `border` ring. Right-hand time column 12/500 muted, `now` in orange 600.

### 6. Profile (`6_profile`)
`Profile` (28/800) with a 44px gear button (`field`, radius 14) on the right.
Row: 72px avatar (orange gradient circle, `MG` 24/800 white), `Mohamed Ghanem` (20/700),
`mohamed@example.com` (13/500 body), orange `Edit` (14/700).
Stats card (`border`, radius 20): `24`/`Orders`, `3`/`Addresses`, `120`/`Points`, thin dividers,
value 20/800 ink, label 12/500 muted.
Wallet card: orange gradient (top-left `orange` -> bottom-right `orangeDeep`), radius 20,
40 padding, a large translucent white circle bleeding off the top-right corner:
`BITE WALLET` (11/700 white70, letter-spacing 1.4), `$42.50` (30/800 white), two outline buttons
`Top up` and `History` (34 high, white 20% fill, white 30% border, white 13/600, radius 10).
`Recent orders` + orange `See all`. Order rows: 48px thumb (card_burger, card_pizza),
`Burger Barn` / `2 items · $21.40 · Nov 26`, `Napoli Slice` / `1 item · $14.00 · Nov 21`,
`Reorder` outline button (white fill, `orangeBorder` border, orange 13/700, 36 high, radius 12).
Settings rows: 40px `field` icon tile (radius 12) + label 16/600 ink + chevron:
`Saved addresses`, `Payment methods`, `Help & support`, separated by hairlines.
Bottom nav with Profile active.

## Navigation and state

- Bottom nav is present on Home, Search, Orders, Profile (not on onboarding, restaurant,
  checkout or tracking). Restaurant/checkout/tracking push on top with the normal back arrow.
- Cart count shows on the restaurant CTA and updates live when `+` is tapped.
- Keep everything in one `AppScope`-style `InheritedNotifier` or pass the `Cart` down; keep it
  simple and compiling.
