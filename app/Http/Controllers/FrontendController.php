<?php

namespace App\Http\Controllers;

use App\Models\About;
use App\Models\Slider;
use App\Models\Tours;
use App\Models\TourCategories;
use App\Models\Setting;
use App\Models\Visa;
use App\Models\VisaCategories;
use App\Models\ConsultancyMedicine;
use App\Models\ConsultancyMedicineCategories;
use App\Models\StudyAbroad;
use App\Models\StudyAbroadCategories;
use Illuminate\Http\Request;
use App\Models\TeamMember;
use App\Models\Management;
use App\Models\Designation;
use App\Models\Blog;
use App\Models\Cart;
use App\Models\Contact;
use App\Models\Product;
use App\Models\Wishlist;
use Illuminate\Support\Facades\Auth;
use App\Helpers\Helper;
use App\Models\Category;

class FrontendController extends Controller
{
    //

    public function index()
    {
        // Logic to handle the frontend index page

        $sliders = Slider::where('status', 1)
             ->orderBy('sort', 'asc')
            ->get();

         $blogs = Blog::where('status', 1)
             ->orderBy('posted_on', 'desc')
             ->paginate(3);
       $settings = Setting::query()->pluck("value", "setting_name")->toArray();

          $wishlistItems = Auth::check()
        ? Wishlist::with('product')
            ->where('user_id', Auth::id())
            ->whereNull('cart_id')
            ->get()
        : collect();

    $totalPrice = Auth::check()
        ? Wishlist::where('user_id', Auth::id())
            ->whereNull('cart_id')
            ->sum('amount')
        : 0;

       $categories = Category::all();
       $products = Product::all();
     $latestBlogs = Blog::where('status', 1)
                   ->latest()      // created_at descending
                   ->take(3)       // সর্বশেষ 3টি
                   ->get();

        // $tours = Tours::all();
        return view('frontend.index',
        compact('sliders', 'blogs','settings',
        'wishlistItems','totalPrice','categories','products','latestBlogs'));
    }


    public function search(Request $request)
    {
        $query = $request->input('search');

        // Simple search example (adjust fields as needed)
        $products = Product::where('name', 'LIKE', "%{$query}%")
            ->orWhere('description', 'LIKE', "%{$query}%")
            ->paginate(12); // Paginate results

        return view('products.search-results', [
            'products' => $products,
            'query' => $query
        ]);
    }


   public function productDetail($slug)
{
    $settings = Setting::query()->pluck("value", "setting_name")->toArray();

    $wishlistItems = Auth::check()
        ? Wishlist::with('product')
            ->where('user_id', Auth::id())
            ->whereNull('cart_id')
            ->get()
        : collect();

    $totalPrice = Auth::check()
        ? Wishlist::where('user_id', Auth::id())
            ->whereNull('cart_id')
            ->sum('amount')
        : 0;

    $categories = Category::all();

    // Load product with your existing relationships
    $product = Product::with(['getReview.user_info', 'cat_info'])
        ->where('slug', $slug)
        ->firstOrFail();

    // Related products (same category)
    $relatedProducts = Product::where('cat_id', $product->cat_id)
        ->where('id', '!=', $product->id)
        ->inRandomOrder()
        ->limit(4)
        ->get();

    return view('frontend.productDetail', compact(
        'product',
        'settings',
        'wishlistItems',
        'totalPrice',
        'categories',
        'relatedProducts'
    ));
}





    public function wishlist()
        {
            $wishlistItems = Auth::check() ? Auth::user()->wishlists : [];
            return view('wishlist.index', compact('wishlistItems'));
        }

    public function wishlistDelete($id)
    {
        if (Auth::check()) {
            $item = Wishlist::findOrFail($id);
            if ($item->user_id == Auth::id()) {
                $item->delete();
            }
        }
        return redirect()->back()->with('success', 'Item removed from wishlist');
    }

public function cart()
{
    $user = Auth::user();

    // Get cart items for the logged-in user
    $cartItems = $user ? $user->carts()->with('product')->get() : collect();

    // Get wishlist items not in cart
    $wishlistItems = $user
        ? Wishlist::with('product')
            ->where('user_id', $user->id)
            ->whereNull('cart_id')
            ->get()
        : collect();

    // Calculate total price for cart items
    $totalPrice = $cartItems->sum(function($item) {
        return $item->product->price * $item->quantity;
    });

    // Calculate total discount
    $totalDiscount = $cartItems->sum(function($item) {
        return $item->discount ?? 0;
    });

    $categories = Category::all();
    $settings = Setting::pluck("value", "setting_name")->toArray();

    return view('frontend.cart', compact(
        'cartItems', 'wishlistItems', 'totalPrice', 'totalDiscount', 'categories', 'settings'
    ));
}

     public function cartDelete($id)
    {
        if (Auth::check()) {
            $item = Cart::findOrFail($id);
            if ($item->user_id == Auth::id()) {
                $item->delete();
            }
        }
        return redirect()->back()->with('success', 'Item removed from cart');
    }


public function remove(Request $request)
{
    $itemId = $request->id;
    $cartItem = Cart::find($itemId);

    if ($cartItem) {
        $cartItem->delete();
        return redirect()->back()->with('success', 'Item removed from cart');
    }

    return redirect()->back()->with('error', 'Item could not be removed');
}



public function checkout()
{
    $categories = Category::with('children')->whereNull('parent_id')->get();
    $settings = Setting::pluck("value", "setting_name")->toArray();

    $cartItems = Auth::check()
        ? Cart::with('product')
            ->where('user_id', Auth::id())
            ->whereNull('order_id')
            ->get()
        : collect();

    $cartQuantity = $cartItems->sum('quantity'); // total quantity
    $totalPrice = $cartItems->sum(function($item) {
        return $item->price * $item->quantity; // calculate total dynamically
    });
    $totalDiscount = $cartItems->sum('discount'); // if discount exists

    return view('frontend.checkout', compact(
        'categories', 'settings', 'cartItems', 'cartQuantity', 'totalPrice', 'totalDiscount'
    ));
}


public function categoryProducts($slug)
{
    // Get the category by slug
    $category = Category::where('slug', $slug)->firstOrFail();

    // Get all products for this category
    $products = Product::where('cat_id', $category->id)->paginate(12);

    // Get all parent categories with children for the menu
    $categories = Category::with('children')->whereNull('parent_id')->get();

     $settings = Setting::query()->pluck("value", "setting_name")->toArray();

            $wishlistItems = Auth::check()
            ? Wishlist::with('product')
                ->where('user_id', Auth::id())
                ->whereNull('cart_id')
                ->get()
            : collect();

        $totalPrice = Auth::check()
            ? Wishlist::where('user_id', Auth::id())
                ->whereNull('cart_id')
                ->sum('amount')
            : 0;

        $categories = Category::all();

    return view('frontend.category',
    compact('category', 'products', 'categories','settings','wishlistItems', 'totalPrice'));
}


public function cartStore(Request $request)
{
    // Validate request
    $request->validate([
        'product_id' => 'required|exists:products,id',
    ]);

    // Find product
    $product = Product::findOrFail($request->product_id);

    // Check if already in cart for this user
    $existingCartItem = Cart::where('user_id', Auth::id())
        ->where('product_id', $product->id)
        ->whereNull('order_id') // only items not yet ordered
        ->first();

    if ($existingCartItem) {
        // Increase quantity if already exists
        $existingCartItem->quantity += 1;
        $existingCartItem->amount = $existingCartItem->quantity * $existingCartItem->price;
        $existingCartItem->save();
    } else {
        // Create new cart entry
        Cart::create([
            'user_id'   => Auth::id(),
            'product_id'=> $product->id,
            'quantity'  => 1,
            'price'     => $product->price,
            'amount'    => $product->price * 1,
            'status'    => 'new', // optional: depends on your DB default
        ]);
    }

    return redirect()->back()->with('success', 'Product added to cart!');
}


public function wishlistStore(Request $request)
{
    // Validate product exists
    $request->validate([
        'product_id' => 'required|exists:products,id',
    ]);

    // Get product
    $product = Product::findOrFail($request->product_id);

    // Check if already in wishlist for this user (and not linked to cart)
    $existingWishlistItem = Wishlist::where('user_id', Auth::id())
        ->where('product_id', $product->id)
        ->whereNull('cart_id')
        ->first();

    if ($existingWishlistItem) {
        // If already in wishlist, maybe update quantity or ignore
        return redirect()->back()->with('info', 'This product is already in your wishlist.');
    }

    // Create new wishlist entry
    Wishlist::create([
        'user_id'   => Auth::id(),
        'product_id'=> $product->id,
        'quantity'  => 1,
        'price'     => $product->price,
        'amount'    => $product->price * 1,
    ]);

    return redirect()->back()->with('success', 'Product added to wishlist!');
}


    public function toursByCategory(Request $request , $name)
    {
        $category = TourCategories::where('name', $name)->firstOrFail();

        $query = Tours::where('category_id', $category->id);

        $searchQuery = $request->input('location');
        if ($searchQuery) {
            $query->where('location', 'like', '%' . $searchQuery . '%');
        }

        $tours = $query->get();

        $tourCategories = TourCategories::all();
        $visaCategories = VisaCategories::all();
        $consultancyMedicineCategories = ConsultancyMedicineCategories::all();
        $studyAbroadCategories = StudyAbroadCategories::all();
        $settings = Setting::query()->pluck("value", "setting_name")->toArray();
        $allLocations = Tours::where('category_id', $category->id)
                ->pluck('location')
                ->unique()
                ->filter()
                ->values();


        return view('frontend.category_tours', compact(
            'category',
            'tours',
            'allLocations',
            'tourCategories',
            'visaCategories',
            'studyAbroadCategories',
            'consultancyMedicineCategories',
            'settings'
        ));
    }



    public function visaByCategory($name)
    {
        $category = VisaCategories::where('name', $name)->firstOrFail();
        $visas = Visa::where('category_id', $category->id)->get();
        $tourCategories = TourCategories::all();
        $visaCategories = VisaCategories::all();
        $consultancyMedicineCategories = ConsultancyMedicineCategories::all();
        $studyAbroadCategories = StudyAbroadCategories::all();
        $settings = Setting::query()->pluck("value", "setting_name")->toArray();

        $allLocations = Visa::where('category_id', $category->id)
            ->pluck('location')
            ->unique()
            ->filter()
            ->values();

        return view('frontend.category_visas', compact('category','allLocations', 'visas', 'tourCategories', 'visaCategories', 'studyAbroadCategories', 'consultancyMedicineCategories', 'settings'));
    }

    public function consultancyByCategory($name)
    {
        $category = ConsultancyMedicineCategories::where('name', $name)->firstOrFail();
        $consultancyMedicine = ConsultancyMedicine::where('category_id', $category->id)->get();
        $tourCategories = TourCategories::all();
        $visaCategories = VisaCategories::all();
        $consultancyMedicineCategories = ConsultancyMedicineCategories::all();
        $studyAbroadCategories = StudyAbroadCategories::all();
        $settings = Setting::query()->pluck("value", "setting_name")->toArray();

        $allLocations = ConsultancyMedicine::where('category_id', $category->id)
            ->pluck('location')
            ->unique()
            ->filter()
            ->values();

        return view('frontend.category_consultancy', compact('allLocations','category', 'consultancyMedicine', 'tourCategories', 'visaCategories', 'studyAbroadCategories', 'consultancyMedicineCategories', 'settings'));
    }

    public function consultancyShow($slug)
    {
        $consultancy = ConsultancyMedicine::where('slug', $slug)->firstOrFail();

        return view('frontend.consultancy_details', compact('consultancy'));
    }




    public function studyAbroadByCategory($name)
    {
        $category = StudyAbroadCategories::where('name', $name)->firstOrFail();
        $studyAbroad = StudyAbroad::where('category_id', $category->id)->get();
        $tourCategories = TourCategories::all();
        $visaCategories = VisaCategories::all();
        $consultancyMedicineCategories = ConsultancyMedicineCategories::all();
        $studyAbroadCategories = StudyAbroadCategories::all();
        $settings = Setting::query()->pluck("value", "setting_name")->toArray();
        $allLocations = StudyAbroad::where('category_id', $category->id)
            ->pluck('location')
            ->unique()
            ->filter()
            ->values();

        return view('frontend.category_study_abroad', compact('allLocations','category', 'studyAbroad', 'tourCategories', 'visaCategories', 'studyAbroadCategories', 'consultancyMedicineCategories', 'settings'));
    }




    // public function visaByCategory($name)
    // {
    //     $visaCategories = VisaCategories::where('name', $name)->firstOrFail();
    //     $visas = Visa::where('category_id', $category->id)->get();
    //     $settings = Setting::query()->pluck("value", "setting_name")->toArray();
    //     return view('frontend.category_visa', compact( 'visas','visaCategories','settings'));
    // }

    // public function visaByCategory($name)
    // {
    //     // Get the visa category by name
    //     $category = VisaCategories::where('name', $name)->firstOrFail();

    //     // Get all visas that belong to this category
    //     $visas = Visa::where('category_id', $visaCategories->id)->get();

    //     // Get all settings in key-value format
    //     $settings = Setting::query()->pluck("value", "setting_name")->toArray();
    //     $tourCategories = TourCategories::all();
    //     $visaCategories = VisaCategories::all();
    //     // Return the view with data
    //     return view('frontend.category_visa', compact('visas', 'visaCategories','category','tourCategories', 'settings'));
    // }








    public function show($slug   )
    {
        $tour = Tours::where('slug', $slug)->firstOrFail();
          $tourCategories = TourCategories::all();
        $settings = Setting::query()->pluck("value", "setting_name")->toArray();
        $category = TourCategories::all();
        $visaCategories = VisaCategories::all();
        $consultancyMedicineCategories = ConsultancyMedicineCategories::all();
        $studyAbroadCategories = StudyAbroadCategories::all();
        return view('frontend.tourDetails', compact('tour','tourCategories','settings', 'category',
        'visaCategories', 'consultancyMedicineCategories', 'studyAbroadCategories'));
    }



     public function VisaDetail($slug   )
    {
        $visa = Visa::where('slug', $slug)->firstOrFail();
          $tourCategories = TourCategories::all();
        $settings = Setting::query()->pluck("value", "setting_name")->toArray();
        $category = TourCategories::all();
        $visaCategories = VisaCategories::all();
        $consultancyMedicineCategories = ConsultancyMedicineCategories::all();
        $studyAbroadCategories = StudyAbroadCategories::all();
        return view('frontend.visaDetails', compact('visa','tourCategories','settings', 'category',
        'visaCategories', 'consultancyMedicineCategories', 'studyAbroadCategories'));
    }

     public function MedicineDetail($slug   )
    {
        $medicine = ConsultancyMedicine::where('slug', $slug)->firstOrFail();
          $tourCategories = TourCategories::all();
        $settings = Setting::query()->pluck("value", "setting_name")->toArray();
        $category = TourCategories::all();
        $visaCategories = VisaCategories::all();
        $consultancyMedicineCategories = ConsultancyMedicineCategories::all();
        $studyAbroadCategories = StudyAbroadCategories::all();
        return view('frontend.medicineDetails', compact('medicine','tourCategories','settings', 'category',
        'visaCategories', 'consultancyMedicineCategories', 'studyAbroadCategories'));
    }

     public function studyDetail($slug   )
    {
        $studyAbroad = StudyAbroad::where('slug', $slug)->firstOrFail();
          $tourCategories = TourCategories::all();
        $settings = Setting::query()->pluck("value", "setting_name")->toArray();
        $category = TourCategories::all();
        $visaCategories = VisaCategories::all();
        $consultancyMedicineCategories = ConsultancyMedicineCategories::all();
        $studyAbroadCategories = StudyAbroadCategories::all();
        return view('frontend.studyAbroadDetails', compact('studyAbroad','tourCategories','settings', 'category',
        'visaCategories', 'consultancyMedicineCategories', 'studyAbroadCategories'));
    }




    public function aboutUs()
    {
    $settings = Setting::query()->pluck("value", "setting_name")->toArray();

            $wishlistItems = Auth::check()
            ? Wishlist::with('product')
                ->where('user_id', Auth::id())
                ->whereNull('cart_id')
                ->get()
            : collect();

        $totalPrice = Auth::check()
            ? Wishlist::where('user_id', Auth::id())
                ->whereNull('cart_id')
                ->sum('amount')
            : 0;

        $categories = Category::all();
        $about = About::latest()->first();
        // $category = About::where('title', $title)->firstOrFail();
        return view('frontend.about', compact('settings',
            'wishlistItems',
            'totalPrice',
            'categories',
            'about',
            // 'category'
        ));
    }


    public function teamMember()
    {
        $settings = Setting::query()->pluck("value", "setting_name")->toArray();
        $tourCategories = TourCategories::all();
        $visaCategories = VisaCategories::all();
        $consultancyMedicineCategories = ConsultancyMedicineCategories::all();
        $studyAbroadCategories = StudyAbroadCategories::all();
        $managements = Management::all();
        $designations = Designation::all();
        $teamMembers = TeamMember::all(); // Assuming you have a TeamMember model
        return view('frontend.team_member', compact('settings',
            'tourCategories',
            'visaCategories',
            'consultancyMedicineCategories',
            'studyAbroadCategories',
            'teamMembers',
            'managements',
            'designations'

        ));
    }

    public function teamMemberDetails($name)
    {
        $teamMember = TeamMember::where('name', $name)->firstOrFail();
        $settings = Setting::query()->pluck("value", "setting_name")->toArray();
        $tourCategories = TourCategories::all();
        $visaCategories = VisaCategories::all();
        $consultancyMedicineCategories = ConsultancyMedicineCategories::all();
        $studyAbroadCategories = StudyAbroadCategories::all();
        $managements = Management::all();
        $designations = Designation::all();
        return view('frontend.team_member_details', compact('teamMember', 'settings',
            'tourCategories',
            'visaCategories',
            'consultancyMedicineCategories',
            'studyAbroadCategories',
            'teamMember',
            'managements',
            'designations'

        ));
    }


    public function blog(){
        $settings = Setting::query()->pluck("value", "setting_name")->toArray();

                $wishlistItems = Auth::check()
                ? Wishlist::with('product')
                    ->where('user_id', Auth::id())
                    ->whereNull('cart_id')
                    ->get()
                : collect();

            $totalPrice = Auth::check()
                ? Wishlist::where('user_id', Auth::id())
                    ->whereNull('cart_id')
                    ->sum('amount')
                : 0;

            $categories = Category::all();
            $blogs = Blog::where('status', 1)
                    ->latest()
                    ->get();

        return view('frontend.blog', compact('settings',
            'wishlistItems',
            'totalPrice',
            'categories',
            'blogs',
        ));
    }


    public function blogDetails($title)
    {
        $blog = Blog::where('title', $title)->firstOrFail();
        $settings = Setting::query()->pluck("value", "setting_name")->toArray();

            $wishlistItems = Auth::check()
                ? Wishlist::with('product')
                    ->where('user_id', Auth::id())
                    ->whereNull('cart_id')
                    ->get()
                : collect();

            $totalPrice = Auth::check()
                ? Wishlist::where('user_id', Auth::id())
                    ->whereNull('cart_id')
                    ->sum('amount')
                : 0;

            $categories = Category::all();
        return view('frontend.blog_details', compact('blog', 'settings',
            'wishlistItems',
            'totalPrice',
            'categories'
        ));
    }









      public function contact()
        {

           $settings = Setting::query()->pluck("value", "setting_name")->toArray();

            $wishlistItems = Auth::check()
                ? Wishlist::with('product')
                    ->where('user_id', Auth::id())
                    ->whereNull('cart_id')
                    ->get()
                : collect();

            $totalPrice = Auth::check()
                ? Wishlist::where('user_id', Auth::id())
                    ->whereNull('cart_id')
                    ->sum('amount')
                : 0;

            $categories = Category::all();
            return view('frontend.contact',compact('settings',
                'wishlistItems',
                'totalPrice',
                'categories'
                ));
        }


       public function store(Request $request)
    {
        // dd($request->all());
        $request->validate([
            'name' => 'required|string|max:255',
            'email' => 'required|email|max:255',
            'phone' => 'nullable|string|max:20',
            'subject' => 'nullable|string|max:255',
            'message' => 'required|string',
            'status' => 'required|boolean',
        ]);

        $contact = new Contact();
        $contact->name = $request->name;
        $contact->email = $request->email;
        $contact->phone = $request->phone;
        $contact->subject = $request->subject;
        $contact->message = $request->message;
        $contact->status = $request->status;
        $contact->save();

         return redirect()->back()->with('success', 'Contact created successfully.');
    }


}
