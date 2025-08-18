<?php

namespace App\Http\Controllers;

use App\Models\Category;
use App\Models\Product;
use App\Models\Setting;
use Illuminate\Http\Request;
use App\Models\WarrantyRegistration;
use Laravel\Prompts\Prompt;

class WarrantyRegistrationController extends Controller
{

      public function index()
    {
        $warranties = WarrantyRegistration::latest()->paginate(15);
          $settings = Setting::query()->pluck("value", "setting_name")->toArray();
        return view('admin.warranty.index', compact('warranties','settings'));
    }
   public function create(Request $request)
{
    // Get product by ID from query string
    $productId = $request->query('product_id');
    $product = Product::findOrFail($productId);

    // Auto-fill product name & serial number from product
    $productName = $product->title;
    $serialNumber = $product->serial_number;

    $settings = Setting::query()->pluck("value", "setting_name")->toArray();
    $categories = Category::all();

    return view('frontend.warrantyRegister', compact(
        'productName',
        'serialNumber',
        'settings',
        'categories',
        'product'
    ));
}


    public function store(Request $request){
        $request->validate([
            'name' => 'required|string|max:255',
            'phone' => 'required|string|max:20',
            'email' => 'nullable|email',
            'product_name' => 'required|string',
            'serial_number' => 'required|string',
            'district' => 'required|string',
            'invoice' => 'nullable|file|mimes:jpg,jpeg,png,pdf|max:2048',
        ]);

        $data = $request->all();

        if($request->hasFile('invoice')){
            $fileName = time().'_'.$request->invoice->getClientOriginalName();
            $request->invoice->move(public_path('uploads/invoices'), $fileName);
            $data['invoice'] = $fileName;
        }

        WarrantyRegistration::create($data);

        return redirect()->back()->with('success','Warranty registered successfully!');
    }




    /**
     * Display the details of a single warranty registration.
     */
    public function show($id)
    {
        $warranty = WarrantyRegistration::findOrFail($id);
          $settings = Setting::query()->pluck("value", "setting_name")->toArray();
        return view('admin.warranty.show', compact('warranty','settings'));
    }

}
