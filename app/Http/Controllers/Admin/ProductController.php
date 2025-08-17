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

class ProductController extends Controller
{
    //

    public function __construct()
    {
        $this->middleware('permission:product-list|product-create|product-edit|product-delete')->only('index');
        $this->middleware('permission:product-create')->only(['create', 'store']);
        $this->middleware('permission:product-edit')->only(['edit', 'update']);
        $this->middleware('permission:product-delete')->only('destroy');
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
        $products = Product::orderBy('id', 'DESC')->paginate();
        $settings = Setting::pluck("value", "setting_name")->toArray();

        return view('admin.product.index', compact('products', 'settings'));
    }

    public function create()
    {
        $brands =Brand::get();
        $categories=Category::where('is_parent',1)->get();
        $settings = Setting::pluck("value", "setting_name")->toArray();
        return view('admin.product.create', compact('settings', 'brands','categories'));
    }

    public function store(Request $request)
    {
        $request->validate([
            'title'=>'string|required',
            'summary'=>'string|required',
            'description'=>'string|nullable',
             'photo'=>'required|image|mimes:jpeg,png,jpg,gif,webp|max:2048',
            'size'=>'nullable',
            'stock'=>"required|numeric",
            'cat_id'=>'required|exists:categories,id',
            'brand_id'=>'nullable|exists:brands,id',
            'child_cat_id'=>'nullable|exists:categories,id',
            'is_featured'=>'sometimes|in:1',
            'status'=>'required|in:active,inactive',
            'condition'=>'required|in:default,new,hot',
            'price'=>'required|numeric',
            'discount'=>'nullable|numeric',
            'warranty'=>'nullable'
        ]);

        try {
            $slug = Str::slug($request->input("title"));
            $count = Product::where('slug', $slug)->count();
            if ($count > 0) {
                $slug .= '-' . date('ymdis') . '-' . rand(0, 999);
            }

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
            ]);

            if ($request->hasFile('photo')) {
                $product->photo = $this->uploadImage($request->file('photo'));
            }

            $product->save();
        } catch (QueryException $exception) {
            return redirect()->back()->withInput()->with("error", "Database error: " . $exception->getMessage());
        }

        return redirect()->route('product.index')->with("success", "product has been inserted successfully.");
    }

    public function edit(Product $product)
    {
          // Get all parent categories (assuming parent categories have parent_id = null)
    $categories = Category::where('parent_id', null)->get();

    // Get all brands
    $brands = Brand::all();
        $settings = Setting::pluck("value", "setting_name")->toArray();
        return view("admin.product.edit", compact("product", "settings","categories","brands"));
    }

    public function update(Request $request, Product $product)
    {
        $request->validate([
            'title'=>'string|required',
            'summary'=>'string|required',
            'description'=>'string|nullable',
            'photo'=>'nullable|image|mimes:jpeg,png,jpg,gif,webp|max:2048',
            'size'=>'nullable',
            'stock'=>"required|numeric",
            'cat_id'=>'required|exists:categories,id',
            'child_cat_id'=>'nullable|exists:categories,id',
            'is_featured'=>'sometimes|in:1',
            'brand_id'=>'nullable|exists:brands,id',
            'status'=>'required|in:active,inactive',
            'condition'=>'required|in:default,new,hot',
            'price'=>'required|numeric',
            'discount'=>'nullable|numeric',
            'warranty'=>'nullable'
        ]);

        try {
            $slug = Str::slug($request->input("title"));
            $count = Product::where('slug', $slug)->where('id', '!=', $product->id)->count();
            if ($count > 0) {
                $slug .= '-' . date('ymdis') . '-' . rand(0, 999);
            }

            $parentId = $request->input('is_parent') == 1 ? null : $request->input('parent_id');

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
        } catch (QueryException $exception) {
            return redirect()->back()->withInput()->with("error", "Database error: " . $exception->getMessage());
        }

        return redirect()->route('product.index')->with("success", "product has been updated successfully.");
    }

    public function destroy(Product $product)
    {
        try {
            if ($product->photo && File::exists(public_path('uploads/product/' . $product->photo))) {
                File::delete(public_path('uploads/product/' . $product->photo));
            }

            $product->delete();
        } catch (QueryException $exception) {
            return redirect()->back()->with("error", "Database error: " . $exception->getMessage());
        }

        return redirect()->route('product.index')->with("success", "product has been deleted successfully.");
    }
}
