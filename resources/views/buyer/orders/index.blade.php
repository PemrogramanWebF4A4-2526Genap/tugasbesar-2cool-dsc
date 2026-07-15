@extends('layouts.app')

@section('content')

<div class="max-w-5xl mx-auto px-4 md:px-6 py-8 md:py-16">

    <div class="mb-10">

        <h1 class="text-3xl md:text-4xl font-extrabold text-slate-900">

            My Orders

        </h1>

        <p class="text-slate-500 mt-2">

            Track your recent food orders.

        </p>

    </div>

    <div class="space-y-8">

        @forelse($orders as $order)

            <div class="bg-white rounded-3xl shadow-sm p-5 md:p-8">

                {{-- Header --}}
                <div class="flex items-center justify-between gap-4 mb-6">

                    <div class="min-w-0">
                        <p class="text-sm text-slate-500">
                            Invoice
                        </p>

                        <h2 class="text-lg sm:text-xl md:text-2xl font-bold text-slate-900 break-all">
                            {{ $order->invoice_number }}
                        </h2>
                    </div>

                    <div class="text-right shrink-0">
                        <span class="px-3 py-2 rounded-2xl bg-blue-100 text-blue-700 text-sm font-semibold">
                            {{ ucfirst($order->status) }}
                        </span>
                    </div>

                </div>

                {{-- Items --}}
                <div class="space-y-4">

                    @foreach($order->items as $item)

                        <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4 border-b pb-4">

                            <div class="flex items-start sm:items-center gap-3 md:gap-4">

                                <img src="{{ $item->product->image }}"
                                     class="w-16 h-16 md:w-20 md:h-20 rounded-2xl object-cover shrink-0">

                                <div>

                                    <h3 class="font-bold text-base md:text-lg leading-tight">

                                        {{ $item->product->name }}

                                    </h3>

                                    <p class="text-slate-500">

                                        Qty: {{ $item->quantity }}

                                    </p>

                                </div>

                            </div>

                            <p class="font-bold text-base md:text-lg sm:text-right">

                                Rp {{ number_format($item->subtotal) }}

                            </p>

                        </div>

                    @endforeach

                </div>

                {{-- Footer --}}
                <div class="flex flex-col lg:flex-row lg:items-start lg:justify-between gap-8 mt-6">

                    <div class="w-full lg:w-auto">

                        <p class="text-slate-500 mb-2">

                            Payment Status

                        </p>

                        <div class="flex flex-col sm:flex-row sm:items-center gap-3 mt-2">

                            <span @class([

                                'inline-flex w-fit px-4 py-2 rounded-2xl text-sm font-bold',

                                'bg-yellow-100 text-yellow-700' =>
                                    $order->payment?->status === 'pending',

                                'bg-blue-100 text-blue-700' =>
                                    $order->payment?->status === 'pending_verification',

                                'bg-green-100 text-green-700' =>
                                    $order->payment?->status === 'paid',

                                'bg-red-100 text-red-700' =>
                                    $order->payment?->status === 'failed',

                            ])>

                                {{ ucwords(str_replace('_', ' ', $order->payment?->status ?? 'pending')) }}

                            </span>

                            @if(
                                $order->payment &&
                                $order->payment->payment_method !== 'cod' &&
                                (
                                    !$order->payment->payment_proof ||
                                    $order->payment->status === 'failed'
                                )
                            )

                            @if ($errors->any())

                                <div class="mb-4 p-4 rounded-2xl bg-red-100 text-red-700">

                                    {{ $errors->first() }}

                                </div>

                            @endif

                            @if($order->payment?->status === 'failed')

                                <div class="mb-4 p-4 rounded-2xl bg-red-100 text-red-700">

                                    Payment was rejected by admin.
                                    Please upload a new payment proof.

                                </div>

                            @endif

                            @if(
                                $order->payment->payment_method === 'qris' &&
                                !$order->payment->payment_proof &&
                                $order->payment->status === 'pending'
                            )

                                <button
                                    type="button"
                                    onclick="payWithMidtrans('{{ $order->payment->snap_token }}')"
                                    class="w-full sm:w-auto px-6 py-3 rounded-2xl bg-emerald-600 text-white font-semibold hover:bg-emerald-700 transition">

                                    Pay with QRIS

                                </button>

                            @endif

                        </div>

                        <form
                            action="{{ route('payment.upload', $order->payment->id) }}"
                            method="POST"
                            enctype="multipart/form-data"
                            class="mt-5 space-y-4 max-w-md">

                            @csrf

                            <input type="file"
                                   name="payment_proof"
                                   required
                                   class="block w-full border rounded-xl p-3
                                   file:mr-4 file:py-2 file:px-4
                                       file:rounded-md file:border-0
                                       file:text-sm file:font-semibold
                                       file:bg-blue-600 file:text-white
                                       hover:file:bg-blue-700
                                       cursor-pointer">

                            <button
                                type="submit"
                                class="w-full sm:w-auto px-6 py-3 rounded-2xl bg-blue-600 text-white font-semibold hover:bg-blue-700 transition">

                                Upload Payment Proof

                            </button>

                        </form>

                        @elseif($order->payment?->payment_proof)

                            <div class="mt-5">

                                <p class="font-semibold text-green-600">

                                    Payment Proof Uploaded

                                </p>

                                <img src="{{ asset('storage/' . $order->payment->payment_proof) }}"
                                    class="w-full max-w-[160px] rounded-2xl mt-3 border">

                            </div>

                        @endif

                    </div>

                    <div class="w-full lg:w-auto lg:text-right">

                        <p class="text-slate-500">

                            Total Payment

                        </p>

                        <h2 class="text-2xl md:text-3xl font-extrabold text-blue-600 mb-5">

                            Rp {{ number_format($order->total_price) }}

                        </h2>

                        <a
                        href="{{ route('orders.show', $order) }}"
                        class="block sm:inline-block w-full sm:w-auto text-center px-5 py-3 rounded-2xl bg-slate-900 text-white hover:bg-black transition">

                            View Detail

                        </a>

                        <a
                        href="{{ route('orders.invoice', $order) }}"
                        class="block sm:inline-block w-full sm:w-auto text-center px-5 py-3 rounded-2xl bg-slate-900 text-white hover:bg-black transition mt-3 sm:mt-0 sm:ml-2">

                            View Invoice

                        </a>

                    </div>

                </div>

            </div>

        @empty

            <div class="bg-white rounded-3xl lg:rounded-[40px] p-8 md:p-20 text-center shadow-sm border border-slate-100">

                <div class="flex justify-center mb-6">

                    <div class="w-20 h-20 md:w-24 md:h-24 rounded-full bg-yellow-50 flex items-center justify-center">

                        <i data-lucide="package"
                        class="w-12 h-12 text-yellow-500"></i>

                    </div>

                </div>

                <h2 class="text-2xl md:text-3xl font-bold text-slate-900">

                    No Orders Yet

                </h2>

                <p class="text-slate-500 mt-4 max-w-md mx-auto">

                    Start ordering delicious foods
                    and track your orders here.

                </p>

                <a href="{{ route('home') }}"
                class="inline-flex items-center justify-center gap-2 mt-8 px-6 py-3 rounded-2xl bg-blue-600 text-white font-semibold hover:bg-blue-700 transition w-full sm:w-auto">

                    Browse Foods

                </a>

            </div>

        @endforelse

    </div>

</div>

@endsection

@push('scripts')

<script
    src="https://app.sandbox.midtrans.com/snap/snap.js"
    data-client-key="{{ config('midtrans.client_key') }}">
</script>

<script>

function payWithMidtrans(token){

snap.pay(token, {

    onSuccess: function(result){

        alert("Payment completed. Please upload your payment proof.");

    },

    onPending: function(){

        alert("Please complete the payment and upload your payment proof.");

    },

    onError: function(result){

        alert("Unable to process the payment. Please try again.");;

    },

    onClose: function(){

        alert("You can continue the payment later from My Orders.");

    }

});

}

</script>

@endpush
