<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Product extends Model
{
    use HasFactory;

    protected $fillable=[
        'title',
        'slug',
        'summary',
        'description',
        'cat_id',
        'child_cat_id',
        'price',
        'brand_id',
        'discount',
        'status',
        'photo',
        'size',
        'stock',
        'is_featured',
        'condition',
        'warranty',
           'qr_code',
        'warranty_type',
        'warranty_period',
        'serial_number'
    ];

    public function cat_info(){
        return $this->hasOne('App\Models\Category','id','cat_id');
    }
    public function sub_cat_info(){
        return $this->hasOne('App\Models\Category','id','child_cat_id');
    }
    public static function getAllProduct(){
        return Product::with(['cat_info','sub_cat_info'])->orderBy('id','desc')->paginate(10);
    }
    public function rel_prods(){
        return $this->hasMany('App\Models\Product','cat_id','cat_id')->where('status','active')->orderBy('id','DESC')->limit(8);
    }
    public function getReview(){
        return $this->hasMany('App\Models\ProductReview','product_id','id')->with('user_info')->where('status','active')->orderBy('id','DESC');
    }
    public static function getProductBySlug($slug){
        return Product::with(['cat_info','rel_prods','getReview'])->where('slug',$slug)->first();
    }
    public static function countActiveProduct(){
        $data=Product::where('status','active')->count();
        if($data){
            return $data;
        }
        return 0;
    }

    public function carts(){
        return $this->hasMany(Cart::class)->whereNotNull('order_id');
    }

    public function wishlists(){
        return $this->hasMany(Wishlist::class)->whereNotNull('cart_id');
    }

public function brand(){
    return $this->belongsTo(Brand::class, 'brand_id');
}


public function generateQrCode()
    {
        // Create directory if it doesn't exist
        if (!File::exists(public_path('uploads/qrcodes'))) {
            File::makeDirectory(public_path('uploads/qrcodes'), 0755, true);
        }

        $qrData = [
            'product_id' => $this->id,
            'name' => $this->title,
            'price' => $this->price,
            'warranty' => $this->warranty_details,
            'date' => now()->format('Y-m-d')
        ];

        $qrCode = QrCode::format('png')
            ->size(300)
            ->generate(json_encode($qrData));

        $fileName = 'product_'.$this->id.'_'.time().'.png';
        $path = public_path('uploads/qrcodes/'.$fileName);

        // Delete old QR code if exists
        if ($this->qr_code && File::exists(public_path('uploads/qrcodes/'.$this->qr_code))) {
            File::delete(public_path('uploads/qrcodes/'.$this->qr_code));
        }

        file_put_contents($path, $qrCode);

        $this->qr_code = $fileName;
        $this->save();

        return $fileName;
    }

    /**
     * Get QR code URL
     */
    public function getQrCodeUrlAttribute()
    {
        if ($this->qr_code) {
            return asset('uploads/qrcodes/'.$this->qr_code);
        }
        return null;
    }

    /**
     * Warranty details
     */
    public function getWarrantyDetailsAttribute()
    {
        if ($this->warranty) {
            return [
                'type' => $this->warranty_type,
                'period' => $this->warranty_period,
                'terms' => $this->warranty
            ];
        }
        return null;
    }


}
