<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class WarrantyRegistration extends Model
{
    use HasFactory;

    protected $fillable = [
        'name','phone','email','product_name','serial_number',
        'shop_name','district','thana','postcode','street_address','invoice'
    ];
}
