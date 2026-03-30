# Yindii Flutter Challenge

Welcome! This is a Flutter app for browsing and ordering surplus food boxes from local restaurants.

The app is partially implemented and broken in several places. Your job is to get it working correctly. Explore the codebase, find the issues, and fix them.

---

## Your Tasks

- [x] **Task 1 — The home screen does not load any food boxes.**

The `_loadBoxes()` method in `home_page.dart` was completely empty. It was called in `initState()` on startup but had no body, so `_boxes` stayed empty and `_isLoading` stayed true forever, leaving the user stuck on a spinner.

I filled in the method so it actually calls `_service.fetchBoxes()`, stores the result in `_boxes`, and flips `_isLoading` to false. I also wrapped the whole thing in a try/catch so if the fetch fails for any reason, we set `_errorMessage` instead of silently failing. The error UI was already built in the widget tree, it just never got triggered because the method never ran.

- [x] **Task 2 — The app crashes when displaying the list of food boxes.**

The `GridView.builder` in `home_page.dart` was placed directly inside a `Column` without being wrapped in an `Expanded`. In Flutter, a `Column` gives its children unbounded vertical space by default, and a `GridView` also tries to expand infinitely, so Flutter couldn't determine the size of the grid and threw a "Cannot hit test a render box with no size" error.

The loading spinner and the error state were both already wrapped in `Expanded`, so the fix was just to do the same for the `GridView.builder`. I wrapped it in an `Expanded` so it takes up whatever vertical space is left after the header and the category filter.

- [x] **Task 3 — The prices displayed on the food cards are incorrect.**

In `food_box.dart`, the `discountedPrice` getter was using `+` instead of `-`. So instead of subtracting the discount from the original price, it was adding it. A $18 item with 50% off was showing as $27 instead of $9.

The fix is literally one character: changed `+` to `-` in the formula. That also fixes `savedAmount` which depends on `discountedPrice`, so both values are now correct everywhere they're used (cards, cart, orders).

- [x] **Task 4 — Placed orders do not appear on the Orders screen.**

In `order_service.dart`, the `createOrder()` method was building the `Order` object correctly but never actually storing it. It just returned it without adding it to the `_orders` list. So when `fetchOrders()` was called on the Orders screen, `_orders` was always empty.

Added `_orders.add(order)` right before the return statement. That's it, one line. Now the order is persisted in memory and shows up when the user navigates to the Orders page.

- [x] **Task 5 — Cancelling an order has no effect.**

In `order_service.dart`, the `updateStatus()` method was calling `copyWith(status: status)` but not saving the result. In Dart, `Order` is immutable (all fields are `final`), so `copyWith` doesn't modify the existing object, it creates a brand new copy with the updated status. The problem is that this new copy was being thrown away immediately, and the original order in the list stayed unchanged.

Fixed by reassigning the result back into the list: `_orders[index] = _orders[index].copyWith(status: status)`. Now the old order gets replaced by the updated copy, and the status change actually persists.

- [x] **Task 6 — A user can add more items to the cart than what is actually in stock.**

In `cart_provider.dart`, the `addItem()` method had no stock check at all. You could keep clicking "Add to Cart" and the quantity would just go up forever, even if only 3 boxes were available.

I changed `addItem()` to compare the current quantity in the cart with `availableCount` before incrementing. If the limit is reached, it returns `false` instead of adding. I also changed the return type from `void` to `bool` so the UI can react. In `food_box_card.dart`, the snackbar now shows "Stock limit reached" instead of "added to cart" when it hits the cap.

- [x] **Task 7 — If fetching orders fails, the app gives the user no indication that anything went wrong.**

In `orders_page.dart`, the `_fetchOrders()` method had a `catch` block that just set `_isLoading` to false and did nothing else. If the fetch failed, the user would see "No orders yet" as if everything was fine, with no way to know something went wrong or to retry.

I added an `_errorMessage` variable to the state. When the fetch fails, it gets filled with the error message. In the UI, I added a new condition: if `_errorMessage` is not null, we show an error icon, the error text, and a "Retry" button that calls `_fetchOrders()` again. Same pattern that was already used on `HomePage` for the food boxes.

- [x] **Task 8 — Tapping "Cancel" or the delete icon multiple times in quick succession can trigger multiple overlapping operations on the same order.**

In `orders_page.dart`, both `_cancelOrder()` and `_deleteOrder()` were async methods with no protection against being called multiple times while already running. If the user tapped fast enough, it would fire off several requests on the same order at once.

I added a `Set<String> _processingOrderIds` that tracks which orders are currently being processed. At the start of each method, if the order ID is already in the set, we bail out immediately. Otherwise we add the ID, do the operation, and remove it in a `finally` block so it always gets cleaned up even if something throws. On the UI side, the Cancel and Delete buttons are disabled (grayed out) while their order is being processed, so the user can see that something is happening.

- [x] **Task 9 — There is an inconsistency in how the app's services are set up. One of them is managed in a way that could cause unexpected behaviour if the screen is ever recreated.**

In `home_page.dart`, the `FoodBoxService` was being instantiated directly inside the state class (`final FoodBoxService _service = FoodBoxService();`). This defeated the purpose of the `MultiProvider` setup in `main.dart` and would cause the service to be recreated from scratch any time the `HomePage` is removed and recreated from the widget tree. 

I removed the local `_service` variable and updated `_loadBoxes()` to read the singleton instance from the provider tree instead using `context.read<FoodBoxService>()`. Now all services are correctly and consistently managed by the app-level `Provider`s.

---

## Notes

- The app uses `provider` for state management.
- All data is mocked in-memory — there is no real backend.
- Focus on correctness first; feel free to improve anything else you notice along the way.

Good luck!
