<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Setting;
use App\Models\Shipping;
use Illuminate\Database\QueryException;
use Illuminate\Support\Str;
use Illuminate\Http\Request;

class ShippingController extends Controller
{
    //


        public function __construct()
        {
            $this->middleware('permission:shipping-list|shipping-create|shipping-edit|shipping-delete')->only('index');
            $this->middleware('permission:shipping-create')->only(['create', 'store']);
            $this->middleware('permission:shipping-edit')->only(['edit', 'update']);
            $this->middleware('permission:shipping-delete')->only('destroy');
        }

  public function index()
{
    $shippings  = Shipping::orderBy('id', 'DESC')->paginate(); // paginate() for links
    $settings = Setting::pluck("value", "setting_name")->toArray();

    return view('admin.shipping.index', compact('shippings', 'settings'));
}


    /**
     * Show the form for creating a new resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function create()
    {
           $settings = Setting::pluck("value", "setting_name")->toArray();
        return view('admin.shipping.create',compact('settings'));
    }


    public function store(Request $request)
{
    // Form Validation
    $request->validate([
        "type" => "required|string|max:255",
        "status" => "nullable|in:active,inactive", // optional validation for status
    ]);

    try {


        // Save shipping
        $shipping = new Shipping();
        $shipping->fill([
            "type" => $request->input("type"),
            "price" => $request->input("price"),
            "status" => $request->input("status", 'inactive'), // default inactive if not provided
        ]);
        $shipping->save();

    } catch (QueryException $exception) {
        return redirect()
            ->back()
            ->withInput()
            ->with("error", "Database error: " . $exception->getMessage());
    }

    return redirect()
        ->route('shipping.index')
        ->with("success", "shipping has been inserted successfully.");
}

    public function edit(Shipping $shipping)
    {
        $settings = Setting::pluck("value", "setting_name")->toArray();
        return view("admin.shipping.edit", compact("shipping", "settings"));
    }


   public function update(Request $request, Shipping $shipping)
{
    // Form Validation
    $request->validate([
        "type" => "required|string|max:255",
        "status" => "nullable|in:active,inactive",
    ]);

    try {
        // Generate slug from type


        // Update shipping
        $shipping->fill([
            "type" => $request->input("type"),
              "price" => $request->input("price"),
            "status" => $request->input("status", 'inactive'),
        ]);

        $shipping->save();

    } catch (QueryException $exception) {
        return redirect()
            ->back()
            ->withInput()
            ->with("error", "Database error: " . $exception->getMessage());
    }

    return redirect()
        ->route('shipping.index')
        ->with("success", "shipping has been updated successfully.");
}


    public function destroy(Shipping $shipping)
    {
        try {
            // পুরনো image ফাইল ডিলিট (optional but recommended)



            // ডেটাবেজ থেকে ডিলিট
            $shipping->delete();

            return redirect()->route('shipping.index')->with('success', 'shipping has been deleted successfully.');
        } catch (QueryException $e) {
            return back()->back()->with('error', 'Delete failed. Database Error (Code: ' . $e->getCode() . ')');
        }
    }
}
