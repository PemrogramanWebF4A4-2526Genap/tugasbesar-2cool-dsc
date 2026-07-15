@php
    use App\Models\Setting;

    $setting = Setting::first();

    $baseDeliveryFee =
        $setting?->delivery_fee ?? 10000;
@endphp
@extends('layouts.app')

@section('content')

@php
$total = $cart->items->sum(function ($item) {
    return $item->product->price * $item->quantity;
});
@endphp

<div class="max-w-6xl mx-auto px-4 md:px-6 py-8 md:py-12">

    <h1 class="text-3xl md:text-4xl font-extrabold text-slate-900 mb-6 md:mb-10">

        Checkout

    </h1>

    <div class="grid grid-cols-1 lg:grid-cols-3 gap-6 md:gap-8">

        {{-- LEFT --}}
        <div class="lg:col-span-2">

            <form action="{{ route('checkout.process') }}"
                  method="POST"
                  class="confirm-action bg-white rounded-3xl shadow-sm p-5 md:p-8 space-y-6">

                @csrf

                <div>

                    <label class="font-semibold">
                        Delivery Address
                    </label>

                    <textarea name="address"
                              rows="4"
                              class="w-full mt-2 rounded-2xl border-slate-200 focus:ring-blue-500 focus:border-blue-500"></textarea>

                </div>

                <div>

                    <label class="font-semibold">
                        Phone Number
                    </label>

                    <input type="text"
                           name="phone"
                           class="w-full mt-2 rounded-2xl border-slate-200 focus:ring-blue-500 focus:border-blue-500">

                </div>

                <div>

                    <label class="font-semibold">
                        Delivery Option
                    </label>

                    <select name="shipping_method"
                            id="shipping-method"
                            class="w-full mt-2 rounded-2xl border-slate-200 focus:ring-blue-500 focus:border-blue-500">

                                <option value="regular"
                                        data-cost="{{ $baseDeliveryFee }}">

                                    Standard Delivery • 30-45 mins •

                                    Rp {{ number_format($baseDeliveryFee) }}

                                </option>

                                <option value="express"
                                        data-cost="{{ $baseDeliveryFee + 10000 }}">

                                    Priority Delivery • 15-25 mins •

                                    Rp {{ number_format($baseDeliveryFee + 10000) }}

                                </option>

                                <option value="same_day"
                                        data-cost="{{ $baseDeliveryFee + 25000 }}">

                                    Instant Rider • 5-15 mins •

                                    Rp {{ number_format($baseDeliveryFee + 25000) }}

                                </option>

                    </select>

                </div>

                <div>

                    <label class="font-semibold">
                        Payment Method
                    </label>

                    <select name="payment_method"
                            class="w-full mt-2 rounded-2xl border-slate-200 focus:ring-blue-500 focus:border-blue-500">

                            <option value="dinepay">
                                DinePay Wallet
                            </option>

                            <option value="qris">
                                QRIS Payment
                            </option>

                            <option value="cod">
                                Cash On Delivery
                            </option>

                    </select>

                </div>

                <div id="payment-info"
                     class="mt-4 p-5 rounded-2xl bg-blue-50">

                    {{-- DinePay --}}
                    <div id="dinepay-box">

                        <h3 class="font-bold text-blue-700">

                            DinePay Wallet

                        </h3>

                        <p class="text-sm text-blue-600 mt-2">

                            Pay instantly using your DinePay balance.

                        </p>

                    </div>

                    {{-- QRIS --}}
                    <div id="qris-box" class="hidden text-center">

                        <div class="w-24 h-24 mx-auto rounded-full bg-blue-100 flex items-center justify-center">

                            <i data-lucide="qr-code" class="w-12 h-12 text-blue-600"></i>

                        </div>

                        <h3 class="mt-5 text-xl font-bold text-slate-900">

                            QRIS Payment

                        </h3>

                        <p class="mt-3 text-slate-600">

                            After your order is created, you can generate a dynamic QRIS
                            powered by Midtrans from the <strong>My Orders</strong> page.

                        </p>

                    </div>

                    {{-- COD --}}
                    <div id="cod-box" class="hidden">

                        <h3 class="font-bold text-yellow-700">

                            Cash On Delivery

                        </h3>

                        <p class="text-sm text-yellow-600 mt-2">

                            Please prepare the exact cash when your order arrives.

                        </p>

                    </div>

                </div>

                <div>

                    <label class="font-semibold">
                        Delivery Notes
                    </label>

                    <textarea name="notes"
                              rows="3"
                              class="w-full mt-2 rounded-2xl border-slate-200 focus:ring-blue-500 focus:border-blue-500"></textarea>

                </div>

                <button type="submit"
                    class="w-full py-4 rounded-2xl bg-blue-600 text-white font-bold hover:bg-blue-700 transition-all duration-300 active:scale-[0.98]">

                    Place Order

                </button>

            </form>

        </div>

        {{-- RIGHT --}}
        <div>

            <div class="bg-white rounded-3xl shadow-sm p-5 md:p-8">

                <h2 class="text-xl md:text-2xl font-bold mb-6">
                    Your Order
                </h2>

                <div class="space-y-4">

                    @foreach($cart->items as $item)

                        <div class="flex items-start justify-between gap-4">

                            <div>

                                <p class="font-semibold leading-tight">
                                    {{ $item->product->name }}
                                </p>

                                <p class="text-sm text-slate-500">
                                    x{{ $item->quantity }}
                                </p>

                            </div>

                            <p class="font-bold">

                                Rp {{ number_format(
                                    $item->product->price * $item->quantity
                                ) }}

                            </p>

                        </div>

                    @endforeach

                </div>

                <div class="flex items-center justify-between mt-6 pt-6 border-t border-slate-100">

                    <p class="text-slate-500">

                        Shipping

                    </p>

                    <p id="shipping-cost"
                       class="font-bold">

                        Rp {{ number_format($baseDeliveryFee) }}

                    </p>

                </div>

                <div class="border-t mt-6 pt-6">

                    <div class="flex items-center justify-between gap-4">

                        <p class="text-lg font-semibold">

                            Total

                        </p>

                        <p class="text-2xl md:text-3xl font-extrabold text-blue-600">

                            <span id="total-price">

                                Rp {{ number_format($total + $baseDeliveryFee) }}

                            </span>

                        </p>

                    </div>

                </div>

            </div>

        </div>

    </div>

</div>


@push('scripts')

<script>

    const shippingMethod =
        document.getElementById('shipping-method');

    const shippingCost =
        document.getElementById('shipping-cost');

    const totalPrice =
        document.getElementById('total-price');

    const subtotal = {{ $total }};

    shippingMethod.addEventListener('change', () => {

        const selected =
            shippingMethod.options[
                shippingMethod.selectedIndex
            ];

        const cost =
            parseInt(selected.dataset.cost);

        shippingCost.innerText =
            'Rp ' + cost.toLocaleString('id-ID');

        totalPrice.innerText =
            'Rp ' + (subtotal + cost)
                .toLocaleString('id-ID');

        qrisTotal.innerText =
            'Rp ' + (subtotal + cost)
                .toLocaleString('id-ID');

    });

    const paymentMethod =
        document.querySelector('[name="payment_method"]');

    const dinepayBox =
        document.getElementById('dinepay-box');

    const qrisBox =
        document.getElementById('qris-box');

    const codBox =
        document.getElementById('cod-box');

    const qrisTotal =
        document.getElementById('qris-total');

    paymentMethod.addEventListener('change', () => {

        dinepayBox.classList.add('hidden');
        qrisBox.classList.add('hidden');
        codBox.classList.add('hidden');

        if (paymentMethod.value === 'dinepay') {

            dinepayBox.classList.remove('hidden');

        }

        if (paymentMethod.value === 'qris') {

            qrisBox.classList.remove('hidden');

        }

        if (paymentMethod.value === 'cod') {

            codBox.classList.remove('hidden');

        }

    });

</script>

@endpush
@endsection
