<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use App\Models\Order;

class Payment extends Model
{
    protected $fillable = [

        'order_id',

        'payment_method',

        'payment_proof',

        'amount',

        'status',

        'transaction_id',

        'snap_token',
    ];

    public function order()
    {
        return $this->belongsTo(Order::class);
    }
}
