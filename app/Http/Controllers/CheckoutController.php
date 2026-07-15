<?php

namespace App\Http\Controllers;

use App\Models\Cart;
use App\Models\Order;
use App\Models\Payment;
use App\Models\OrderItem;
use Illuminate\Support\Str;
use Illuminate\Http\Request;
use App\Models\Notification;
use App\Models\Setting;
use Midtrans\Config;
use Midtrans\Snap;

class CheckoutController extends Controller
{
    public function index()
    {
        $cart = auth()->user()->cart()->with("items.product")->first();

        $setting = Setting::first();

        return view("buyer.checkout.index", compact("cart"));
    }

    public function process(Request $request)
    {
        $request->validate([
            "address" => "required",
            "phone" => "required",
            "shipping_method" => "required",
            "payment_method" => "required",
        ]);

        $cart = auth()->user()->cart()->with("items.product")->first();

        if (!$cart || $cart->items->isEmpty()) {
            return redirect()
                ->route("cart.index")
                ->with("error", "Your cart is empty.");
        }

        $total = $cart->items->sum(
            fn($item) => $item->product->price * $item->quantity,
        );

        $setting = Setting::first();

        $baseDeliveryFee = $setting?->delivery_fee ?? 10000;

        $shippingCost = match ($request->shipping_method) {
            "regular" => $baseDeliveryFee,

            "express" => $baseDeliveryFee + 10000,

            "same_day" => $baseDeliveryFee + 25000,

            default => $baseDeliveryFee,
        };

        foreach ($cart->items as $item) {
            if ($item->quantity > $item->product->stock) {
                return redirect()
                    ->back()
                    ->with(
                        "error",
                        $item->product->name . " stock is insufficient.",
                    );
            }
        }

        $order = Order::create([
            "user_id" => auth()->id(),

            "invoice_number" => "INV-" . strtoupper(Str::random(10)),

            "address" => $request->address,

            "phone" => $request->phone,

            "notes" => $request->notes,

            "total_price" => $total + $shippingCost,

            "shipping_method" => $request->shipping_method,

            "status" => "pending",
        ]);

        foreach ($cart->items as $item) {
            OrderItem::create([
                "order_id" => $order->id,

                "product_id" => $item->product_id,

                "quantity" => $item->quantity,

                "price" => $item->product->price,

                "subtotal" => $item->product->price * $item->quantity,
            ]);
        }

        $payment = Payment::create([
            "order_id" => $order->id,

            "payment_method" => $request->payment_method,

            "amount" => $total + $shippingCost,

            "status" => "pending",
        ]);

        if ($request->payment_method === "qris") {

            Config::$serverKey = config("midtrans.server_key");
            Config::$isProduction = config("midtrans.is_production");
            Config::$isSanitized = config("midtrans.is_sanitized");
            Config::$is3ds = config("midtrans.is_3ds");

            $params = [

                "transaction_details" => [

                    "order_id" => $order->invoice_number,

                    "gross_amount" => (int) $order->total_price,

                ],

                "customer_details" => [

                    "first_name" => auth()->user()->name,

                    "email" => auth()->user()->email,

                ],

                "callbacks" => [

                    "finish" => route("orders.index"),

                    "error" => route("orders.index"),

                    "pending" => route("orders.index"),

                ],

            ];

            $snapToken = Snap::getSnapToken($params);

            $payment->update([
                "transaction_id" => $order->invoice_number,
                "snap_token" => $snapToken,
            ]);
        }

        $cart->items()->delete();

        Notification::create([
            "user_id" => auth()->id(),

            "title" => "Order Created",

            "message" =>
                "Your order " .
                $order->invoice_number .
                " has been successfully created.",
        ]);

        return redirect("/")->with("success", "Order created successfully.");
    }
}
