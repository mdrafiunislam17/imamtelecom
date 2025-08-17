<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Brand;
use App\Models\Setting;
use Illuminate\Database\QueryException;
use Illuminate\Support\Str;
use Illuminate\Http\Request;

class BrandController extends Controller
{
    //

        public function __construct()
        {
            $this->middleware('permission:brand-list|brand-create|brand-edit|brand-delete')->only('index');
            $this->middleware('permission:brand-create')->only(['create', 'store']);
            $this->middleware('permission:brand-edit')->only(['edit', 'update']);
            $this->middleware('permission:brand-delete')->only('destroy');
        }

  public function index()
{
    $brands  = Brand::orderBy('id', 'DESC')->paginate(); // paginate() for links
    $settings = Setting::pluck("value", "setting_name")->toArray();

    return view('admin.brand.index', compact('brands', 'settings'));
}


    /**
     * Show the form for creating a new resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function create()
    {
           $settings = Setting::pluck("value", "setting_name")->toArray();
        return view('admin.brand.create',compact('settings'));
    }


    public function store(Request $request)
{
    // Form Validation
    $request->validate([
        "title" => "required|string|max:255",
        "status" => "nullable|in:active,inactive", // optional validation for status
    ]);

    try {
        // Generate slug from title
        $slug = Str::slug($request->input("title"));

        // Ensure slug is unique
        $count = Brand::where('slug', $slug)->count();
        if ($count > 0) {
            $slug .= '-' . date('ymdis') . '-' . rand(0, 999);
        }

        // Save brand
        $brand = new Brand();
        $brand->fill([
            "title" => $request->input("title"),
            "slug" => $slug,
            "status" => $request->input("status", 'inactive'), // default inactive if not provided
        ]);
        $brand->save();

    } catch (QueryException $exception) {
        return redirect()
            ->back()
            ->withInput()
            ->with("error", "Database error: " . $exception->getMessage());
    }

    return redirect()
        ->route('brand.index')
        ->with("success", "Brand has been inserted successfully.");
}

    public function edit(Brand $brand)
    {
        $settings = Setting::pluck("value", "setting_name")->toArray();
        return view("admin.brand.edit", compact("brand", "settings"));
    }


   public function update(Request $request, Brand $brand)
{
    // Form Validation
    $request->validate([
        "title" => "required|string|max:255",
        "status" => "nullable|in:active,inactive",
    ]);

    try {
        // Generate slug from title
        $slug = Str::slug($request->input("title"));

        // Ensure uniqueness, excluding the current brand's ID
        $count = Brand::where('slug', $slug)
                      ->where('id', '!=', $brand->id)
                      ->count();

        if ($count > 0) {
            $slug .= '-' . date('ymdis') . '-' . rand(0, 999);
        }

        // Update brand
        $brand->fill([
            "title" => $request->input("title"),
            "slug" => $slug,
            "status" => $request->input("status", 'inactive'),
        ]);

        $brand->save();

    } catch (QueryException $exception) {
        return redirect()
            ->back()
            ->withInput()
            ->with("error", "Database error: " . $exception->getMessage());
    }

    return redirect()
        ->route('brand.index')
        ->with("success", "Brand has been updated successfully.");
}


    public function destroy(Brand $brand)
    {
        try {
            // পুরনো image ফাইল ডিলিট (optional but recommended)



            // ডেটাবেজ থেকে ডিলিট
            $brand->delete();

            return redirect()->route('brand.index')->with('success', 'brand has been deleted successfully.');
        } catch (QueryException $e) {
            return back()->back()->with('error', 'Delete failed. Database Error (Code: ' . $e->getCode() . ')');
        }
    }

}
