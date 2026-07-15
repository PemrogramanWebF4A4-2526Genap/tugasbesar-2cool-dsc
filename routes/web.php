<?php

use App\Http\Controllers\ProfileController;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\HomeController;
use App\Http\Controllers\Seller\ProductController;
use App\Http\Controllers\CartController;
use App\Http\Controllers\CheckoutController;
use App\Http\Controllers\OrderController;
use App\Http\Controllers\Seller\OrderManagementController;
use App\Http\Controllers\Admin\AdminDashboardController;
use App\Http\Controllers\ReviewController;
use App\Http\Controllers\Admin\CategoryController;
use App\Http\Controllers\Admin\ProductController as AdminProductController;
use App\Http\Controllers\Admin\OrderController as AdminOrderController;
use App\Http\Controllers\WishlistController;
use App\Http\Controllers\Admin\UserController;
use App\Http\Controllers\Admin\ReportController;
use App\Http\Controllers\Admin\SettingController;

Route::get("/", [HomeController::class, "index"])->name("home");

Route::middleware(["auth"])->group(function () {
    Route::get("/profile", [ProfileController::class, "edit"])->name(
        "profile.edit",
    );

    Route::patch("/profile", [ProfileController::class, "update"])->name(
        "profile.update",
    );

    Route::delete("/profile", [ProfileController::class, "destroy"])->name(
        "profile.destroy",
    );

    Route::get("/admin-test", function () {
        return "Admin Only";
    })->middleware("role:admin");

    Route::post("/cart/add/{product}", [CartController::class, "add"])->name(
        "cart.add",
    );

    Route::get("/cart", [CartController::class, "index"])->name("cart.index");

    Route::delete("/cart/remove/{cartItem}", [
        CartController::class,
        "remove",
    ])->name("cart.remove");

    Route::patch("/cart/increase/{cartItem}", [
        CartController::class,
        "increase",
    ])->name("cart.increase");

    Route::patch("/cart/decrease/{cartItem}", [
        CartController::class,
        "decrease",
    ])->name("cart.decrease");

    Route::get("/checkout", [CheckoutController::class, "index"])->name(
        "checkout.index",
    );

    Route::post("/checkout/process", [
        CheckoutController::class,
        "process",
    ])->name("checkout.process");

    Route::get("/my-orders", [OrderController::class, "index"])->name(
        "orders.index",
    );

    Route::get("/my-orders/{order}", [OrderController::class, "show"])->name(
        "orders.show",
    );

    Route::post("/payment/upload/{payment}", [
        OrderController::class,
        "uploadProof",
    ])->name("payment.upload");

    Route::post("/payment/{payment}/snap", [
        OrderController::class,
        "generateSnapToken",
    ])->name("payment.snap");

    Route::post("/reviews/{product}", [ReviewController::class, "store"])->name(
        "reviews.store",
    );

    Route::post("/wishlist/{product}", [
        WishlistController::class,
        "store",
    ])->name("wishlist.store");

    Route::get("/wishlist", [WishlistController::class, "index"])->name(
        "wishlist.index",
    );

    Route::delete("/wishlist/{wishlist}", [
        WishlistController::class,
        "destroy",
    ])->name("wishlist.destroy");

    Route::get("/orders/{order}/invoice", [
        OrderController::class,
        "invoice",
    ])->name("orders.invoice");
});

Route::middleware(["auth", "role:seller"])
    ->prefix("seller")
    ->group(function () {
        Route::get("/dashboard", [
            \App\Http\Controllers\DashboardController::class,
            "index",
        ])->name("seller.dashboard");

        Route::resource("products", ProductController::class)->names(
            "seller.products",
        );

        Route::get("/orders", [
            OrderManagementController::class,
            "index",
        ])->name("seller.orders.index");

        Route::patch("/orders/{order}/status", [
            OrderManagementController::class,
            "updateStatus",
        ])->name("seller.orders.status");
    });

Route::middleware(["auth", "role:admin"])
    ->prefix("admin")
    ->group(function () {
        Route::get("/dashboard", [
            AdminDashboardController::class,
            "index",
        ])->name("admin.dashboard");

        Route::resource("/categories", CategoryController::class);

        Route::resource("products", AdminProductController::class)->names(
            "admin.products",
        );

        Route::get("/orders", [AdminOrderController::class, "index"])->name(
            "admin.orders.index",
        );

        Route::patch("/payments/{payment}/verify", [
            AdminOrderController::class,
            "verify",
        ])->name("admin.payments.verify");

        Route::patch("/payments/{payment}/reject", [
            AdminOrderController::class,
            "reject",
        ])->name("admin.payments.reject");

        Route::get("/users", [UserController::class, "index"])->name(
            "admin.users.index",
        );

        Route::patch("/users/{user}/suspend", [
            UserController::class,
            "suspend",
        ])->name("admin.users.suspend");

        Route::patch("/users/{user}/unsuspend", [
            UserController::class,
            "unsuspend",
        ])->name("admin.users.unsuspend");

        Route::patch("/products/{product}/toggle", [
            AdminProductController::class,
            "toggle",
        ])->name("admin.products.toggle");

        Route::get("/reports", [ReportController::class, "index"])->name(
            "admin.reports.index",
        );

        Route::patch("/admin/users/{user}/verify", [
            UserController::class,
            "verifySeller",
        ])->name("admin.users.verify");

        Route::get("/reports/export/pdf", [
            ReportController::class,
            "exportPdf",
        ])->name("admin.reports.pdf");

        Route::get("/settings", [SettingController::class, "index"])->name(
            "admin.settings.index",
        );

        Route::patch("/settings", [SettingController::class, "update"])->name(
            "admin.settings.update",
        );
    });

Route::get("/products/{product}", [HomeController::class, "show"])->name(
    "products.show",
);

Route::get("/notifications", [OrderController::class, "notifications"])->name(
    "notifications.index",
);

Route::post("/admin/notifications/read", function () {
    \App\Models\Notification::where("user_id", auth()->id())
        ->where("is_read", false)
        ->update([
            "is_read" => true,
        ]);

    return response()->json([
        "success" => true,
    ]);
})->middleware("auth");

Route::post("/seller/notifications/read", function () {
    auth()
        ->user()
        ->notifications()
        ->where("is_read", false)
        ->update([
            "is_read" => true,
        ]);
})->middleware("auth");

require __DIR__ . "/auth.php";
