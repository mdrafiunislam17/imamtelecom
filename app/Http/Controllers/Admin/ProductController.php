<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Brand;
use App\Models\Category;
use App\Models\Product;
use App\Models\Setting;
use Illuminate\Database\QueryException;
use Illuminate\Support\Str;
use Illuminate\Support\Facades\File;
use Illuminate\Http\Request;
use SimpleSoftwareIO\QrCode\Facades\QrCode;
use Endroid\QrCode\Builder\Builder;
use Endroid\QrCode\Writer\PngWriter;
use Illuminate\Support\Facades\Log;

class ProductController extends Controller
{
    public function __construct()
    {
        $this->middleware('permission:product-list|product-create|product-edit|product-delete')->only('index');
        $this->middleware('permission:product-create')->only(['create', 'store']);
        $this->middleware('permission:product-edit')->only(['edit', 'update']);
        $this->middleware('permission:product-delete')->only('destroy');
    }

    /**
     * Generate and save QR code for product
     */
//    private function generateProductQrCode(Product $product): void
// {
//     // Ensure uploads directory exists
//     $qrDirectory = public_path('uploads/qrcodes');
//     if (!File::exists($qrDirectory)) {
//         File::makeDirectory($qrDirectory, 0755, true);
//     }

//     // Prepare QR code data
//     $qrData = [
//         'product_id' => $product->id,
//         'name' => $product->title,
//         'price' => $product->price,
//         'warranty' => $product->warranty,
//         'timestamp' => now()->toDateTimeString()
//     ];

//     $qrFileName = 'product_' . $product->id . '_qr.png';
//     $qrPath = $qrDirectory . '/' . $qrFileName;

//     try {
//         // Generate QR code
//         $result = Builder::create()
//             ->writer(new PngWriter())
//             ->data(json_encode($qrData))
//             ->size(300)
//             ->margin(10)
//             ->build();

//         // Save QR code
//         $result->saveToFile($qrPath);

//         // Update product record
//         $product->update(['qr_code' => $qrFileName]);

//     } catch (\Exception $e) {
//         Log::error("QR Code generation failed for product {$product->id}: " . $e->getMessage());
//         throw $e; // Or handle it differently
//     }
// }


private function generateProductQrCode(Product $product): void
{
    $qrDirectory = public_path('uploads/qrcodes');
    if (!File::exists($qrDirectory)) {
        File::makeDirectory($qrDirectory, 0755, true);
    }

    // Generate a URL that points to the warranty registration route for this product
    $qrUrl = route('warranty.register', ['product_id' => $product->id]);

    $qrFileName = 'product_' . $product->id . '_qr.png';
    $qrPath = $qrDirectory . '/' . $qrFileName;

    try {
        $result = Builder::create()
            ->writer(new PngWriter())
            ->data($qrUrl)  // Use URL instead of JSON
            ->size(300)
            ->margin(10)
            ->build();

        $result->saveToFile($qrPath);

        $product->update(['qr_code' => $qrFileName]);

    } catch (\Exception $e) {
        Log::error("QR Code generation failed for product {$product->id}: " . $e->getMessage());
        throw $e;
    }
}

    /**
     * Upload image to uploads/product folder
     */
    private function uploadImage($photo): string
    {
        $imageName = time() . '.' . $photo->getClientOriginalExtension();
        $photo->move(public_path('uploads/product'), $imageName);
        return $imageName;
    }

    public function index()
    {
        $products = Product::orderBy('id', 'DESC')->paginate(10);
        $settings = Setting::pluck("value", "setting_name")->toArray();

        return view('admin.product.index', compact('products', 'settings'));
    }

    public function create()
    {
        $brands = Brand::get();
        $categories = Category::where('is_parent',1)->get();
        $settings = Setting::pluck("value", "setting_name")->toArray();

        return view('admin.product.create', compact('settings', 'brands','categories'));
    }

    public function store(Request $request)
{
    $request->validate([
        'title' => 'required|string',
        'summary' => 'required|string',
        'description' => 'nullable|string',
        'photo' => 'required|image|mimes:jpeg,png,jpg,gif,webp|max:2048',
        'size' => 'nullable|string',
        'stock' => 'required|numeric',
        'cat_id' => 'required|exists:categories,id',
        'brand_id' => 'nullable|exists:brands,id',
        'child_cat_id' => 'nullable|exists:categories,id',
        'is_featured' => 'sometimes|in:1',
        'status' => 'required|in:active,inactive',
        'condition' => 'required|in:default,new,hot',
        'price' => 'required|numeric',
        'discount' => 'nullable|numeric',
        'warranty' => 'nullable|string'
    ]);

    try {
        // Generate slug
        $slug = Str::slug($request->input("title"));
        $count = Product::where('slug', $slug)->count();
        if ($count > 0) {
            $slug .= '-' . date('ymdis') . '-' . rand(0, 999);
        }

        // Generate unique serial number
        do {
            $serial = 'SN-' . strtoupper(Str::random(10));
        } while (Product::where('serial_number', $serial)->exists());

        // Fill product data
        $product = new Product();
        $product->fill([
            "title" => $request->input("title"),
            "slug" => $slug,
            "summary" => $request->input("summary"),
            "description" => $request->input("description"),
            "size" => $request->input("size"),
            "stock" => $request->input("stock"),
            "status" => $request->input("status", 'inactive'),
            "cat_id" => $request->input("cat_id"),
            "brand_id" => $request->input("brand_id"),
            "child_cat_id" => $request->input("child_cat_id"),
            "is_featured" => $request->input("is_featured"),
            "condition" => $request->input("condition"),
            "price" => $request->input("price"),
            "discount" => $request->input("discount"),
            'warranty' => $request->input('warranty', null),
            'serial_number' => $serial
        ]);

        // Upload photo
        if ($request->hasFile('photo')) {
            $product->photo = $this->uploadImage($request->file('photo'));
        }

        // Save product
        $product->save();

        // Generate QR code
        $this->generateProductQrCode($product);

        return redirect()->route('product.index')->with("success", "Product has been created successfully with QR code and serial number: {$serial}");

    } catch (QueryException $exception) {
        return redirect()->back()->withInput()->with("error", "Database error: " . $exception->getMessage());
    }
}

    public function edit(Product $product)
    {
        $categories = Category::where('parent_id', null)->get();
        $brands = Brand::all();
        $settings = Setting::pluck("value", "setting_name")->toArray();
        return view("admin.product.edit", compact("product", "settings","categories","brands"));
    }

    public function update(Request $request, Product $product)
    {
        $request->validate([
            'title' => 'string|required',
            'summary' => 'string|required',
            'description' => 'string|nullable',
            'photo' => 'nullable|image|mimes:jpeg,png,jpg,gif,webp|max:2048',
            'size' => 'nullable',
            'stock' => "required|numeric",
            'cat_id' => 'required|exists:categories,id',
            'child_cat_id' => 'nullable|exists:categories,id',
            'is_featured' => 'sometimes|in:1',
            'brand_id' => 'nullable|exists:brands,id',
            'status' => 'required|in:active,inactive',
            'condition' => 'required|in:default,new,hot',
            'price' => 'required|numeric',
            'discount' => 'nullable|numeric',
            'warranty' => 'nullable',
            'serial_number' => 'serial_number'
        ]);

        try {
            $slug = Str::slug($request->input("title"));
            $count = Product::where('slug', $slug)->where('id', '!=', $product->id)->count();
            if ($count > 0) {
                $slug .= '-' . date('ymdis') . '-' . rand(0, 999);
            }

            $product->fill([
                "title" => $request->input("title"),
                "slug" => $slug,
                "summary" => $request->input("summary"),
                "description" => $request->input("description"),
                "size" => $request->input("size"),
                "stock" => $request->input("stock"),
                "status" => $request->input("status", 'inactive'),
                "cat_id" => $request->input("cat_id"),
                "brand_id" => $request->input("brand_id"),
                "child_cat_id" => $request->input("child_cat_id"),
                "is_featured" => $request->input("is_featured"),
                "condition" => $request->input("condition"),
                "price" => $request->input("price"),
                "discount" => $request->input("discount"),
                'warranty' => $request->input('warranty', null),
            ]);

            if ($request->hasFile('photo')) {
                // Delete old photo
                if ($product->photo && File::exists(public_path('uploads/product/' . $product->photo))) {
                    File::delete(public_path('uploads/product/' . $product->photo));
                }
                $product->photo = $this->uploadImage($request->file('photo'));
            }

            $product->save();

            // Regenerate QR code if product name or warranty changed
            if ($product->wasChanged('title') || $product->wasChanged('warranty')) {
                $this->generateProductQrCode($product);
            }

        } catch (QueryException $exception) {
            return redirect()->back()->withInput()->with("error", "Database error: " . $exception->getMessage());
        }

        return redirect()->route('product.index')->with("success", "Product has been updated successfully.");
    }

    public function destroy(Product $product)
    {
        try {
            // Delete product photo
            if ($product->photo && File::exists(public_path('uploads/product/' . $product->photo))) {
                File::delete(public_path('uploads/product/' . $product->photo));
            }

            // Delete QR code
            if ($product->qr_code && File::exists(public_path('uploads/qrcodes/' . $product->qr_code))) {
                File::delete(public_path('uploads/qrcodes/' . $product->qr_code));
            }

            $product->delete();
        } catch (QueryException $exception) {
            return redirect()->back()->with("error", "Database error: " . $exception->getMessage());
        }

        return redirect()->route('product.index')->with("success", "Product has been deleted successfully.");
    }
}
