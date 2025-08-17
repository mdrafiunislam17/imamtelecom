<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Order;
use App\Models\Setting;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Notification;
use Illuminate\Support\Str;
use App\Models\Cart;
use App\Models\User;
use App\Notifications\StatusNotification;
use App\Helpers\Helper;
use App\Models\Shipping;
use Dompdf\Helpers;
use Illuminate\Database\QueryException;

class OrderController extends Controller
{
    //



        // public function __construct()
        // {
        //     $this->middleware('permission:order-list|order-create|order-edit|order-delete')->only('index');
        //     $this->middleware('permission:order-create')->only(['create', 'store']);
        //     $this->middleware('permission:order-edit')->only(['edit', 'update']);
        //     $this->middleware('permission:order-delete')->only('destroy');
        // }

        public function index()
        {
            $orders  = Order::orderBy('id','DESC')->paginate(10);; // paginate() for links
            $settings = Setting::pluck("value", "setting_name")->toArray();

            return view('admin.order.index', compact('orders', 'settings'));
        }

        public function create()
            {
                $users  = User::all();
                $shippings = Shipping::all();
                $settings = Setting::pluck("value", "setting_name")->toArray();
                return view('admin.order.create',compact('settings','users','shippings'));
            }


        // public function store(Request $request)
        // {
        //     // dd($request->all());
        //     // Validate form inputs
        //     $request->validate([
        //         'first_name'      => 'string|required',
        //         'last_name'       => 'string|required',
        //         'address1'        => 'string|required',
        //         'address2'        => 'string|nullable',
        //         'coupon'          => 'nullable|numeric',
        //         'phone'           => 'numeric|required',
        //         'post_code'       => 'string|nullable',
        //         'email'           => 'string|required',
        //         'order'        => 'required|integer',
        //         'payment_method'  => 'required|string'
        //     ]);

        //     try {
        //         // Check if cart is empty
        //         $cartItem = Cart::where('user_id', Auth::id())
        //             ->whereNull('order_id')
        //             ->first();

        //         if (!$cartItem) {
        //             return back()->with('error', 'Cart is empty!');
        //         }

        //         // Prepare order data
        //         $orderData = [
        //             'order_number'   => 'ORD-' . strtoupper(Str::random(10)),
        //             'user_id'        => Auth::id(),
        //             'order_id'    => $request->order,
        //             'sub_total'      => Helper::totalCartPrice(),
        //             'quantity'       => Helper::cartCount(),
        //             'coupon'         => session('coupon')['value'] ?? null,
        //             'status'         => 'new',
        //         ];

        //         // Get order cost
        //         $orderCost = order::where('id', $orderData['order_id'])->value('price');

        //         // Calculate total amount
        //         $totalAmount = $orderData['sub_total'] + ($orderCost ?? 0);
        //         if (!empty($orderData['coupon'])) {
        //             $totalAmount -= $orderData['coupon'];
        //         }
        //         $orderData['total_amount'] = $totalAmount;

        //         // Set payment details
        //         if ($request->payment_method === 'paypal') {
        //             $orderData['payment_method'] = 'paypal';
        //             $orderData['payment_status'] = 'paid';
        //         } else {
        //             $orderData['payment_method'] = 'cod';
        //             $orderData['payment_status'] = 'unpaid';
        //         }

        //         // Add order info
        //         $orderData['first_name']      = $request->first_name;
        //         $orderData['last_name']       = $request->last_name;
        //         $orderData['country']         = $request->country;
        //         $orderData['post_code']       = $request->post_code;
        //         $orderData['address1']        = $request->address1;
        //         $orderData['address2']        = $request->address2;
        //         $orderData['phone']           = $request->phone;
        //         $orderData['email']           = $request->email;

        //         // Save order
        //         $order = Order::create($orderData);

        //         // Notify admin
        //         $admin = User::where('role', 'admin')->first();
        //         $details = [
        //             'title'     => 'New order created',
        //             'actionURL' => route('order.show', $order->id),
        //             'fas'       => 'fa-file-alt'
        //         ];
        //         Notification::send($admin, new StatusNotification($details));

        //         // Clear session cart/coupon
        //         session()->forget('cart');
        //         session()->forget('coupon');

        //         // Assign cart items to order
        //         Cart::where('user_id', Auth::id())
        //             ->whereNull('order_id')
        //             ->update(['order_id' => $order->id]);

        //         // Redirect based on payment method
        //         if ($order->payment_method === 'paypal') {
        //             return redirect()->route('payment')->with(['id' => $order->id]);
        //         }

        //         return redirect()->route('home')->with('success', 'Order placed successfully.');

        //     } catch (QueryException $e) {
        //         return back()
        //             ->withInput()
        //             ->with('error', 'Database error: ' . $e->getMessage());
        //     }
        // }


// public function store(Request $request)
// {
//     $validated = $request->validate([
//         'first_name'   => 'required|string|max:255',
//         'last_name'    => 'required|string|max:255',
//         'email'        => 'required|email',
//         'phone'        => 'required|string|max:20',
//         'address1'     => 'required|string|max:255',
//         'city'         => 'required|string|max:100',
//         'post_code'    => 'required|string|max:20',
//         'country'      => 'required|string|max:100',
//         'region_state' => 'required|string',
//     ]);

//     // Get cart data from session
//     $cart = session()->get('cart', []);

//     if (empty($cart)) {
//         return back()->with('error', 'Your cart is empty!');
//     }

//     // Calculate order totals
//     $subTotal = 0;
//     $quantity = 0;

//     foreach ($cart as $item) {
//         $subTotal += $item['price'] * $item['quantity'];
//         $quantity += $item['quantity'];
//     }

//     $shipping = 0; // Or calculate shipping if needed
//     $discount = session()->get('discount', 0);
//     $totalAmount = $subTotal + $shipping - $discount;

//     // Generate a unique order number
//     do {
//         $orderNumber = 'ORD-' . strtoupper(uniqid());
//     } while (Order::where('order_number', $orderNumber)->exists());

//     // Create the order
//     $order = Order::create([
//         'user_id'        => auth()->id(),
//         'order_number'   => $orderNumber,
//         'first_name'     => $validated['first_name'],
//         'last_name'      => $validated['last_name'],
//         'email'          => $validated['email'],
//         'phone'          => $validated['phone'],
//         'address1'       => $validated['address1'],
//         'address2'       => $request->address2 ?? null,
//         'city'           => $validated['city'],
//         'region_state'   => $validated['region_state'],
//         'country'        => $validated['country'],
//         'post_code'      => $validated['post_code'],
//         'status'         => 'pending', // Consider using 'pending' instead of 'new'

//         // Financials
//         'sub_total'      => $subTotal,
//         'quantity'       => $quantity,
//         'delivery_charge'=> $shipping,
//         'total_amount'   => $totalAmount,
//         'coupon'         => $discount > 0 ? $discount : null,
//     ]);

//     // Add order items
//     foreach ($cart as $id => $item) {
//         $order->items()->create([
//             'product_id' => $id,
//             'quantity'   => $item['quantity'],
//             'price'      => $item['price'],
//             // Add any other product details you need
//         ]);
//     }

//     // Clear the cart and discount
//     session()->forget(['cart', 'discount']);

//     return redirect()->back()
//                      ->with('success', 'Order placed successfully!');
// }


//  public function store(Request $request)
//     {
//         // Validate the request
//         $validated = $request->validate([
//             'user_id' => 'required|exists:users,id',
//             'first_name' => 'required|string|max:255',
//             'last_name' => 'required|string|max:255',
//             'email' => 'required|email',
//             'phone' => 'required|string|max:20',
//             'address1' => 'required|string|max:255',
//             'address2' => 'nullable|string|max:255',
//             'country' => 'required|string|max:100',
//             'post_code' => 'nullable|string|max:20',
//             'payment_method' => 'required|string',
//             'status' => 'required|string',
//             'sub_total' => 'required|numeric|min:0',
//             'quantity' => 'required|integer|min:0',
//             'delivery_charge' => 'nullable|numeric|min:0',
//             'total_amount' => 'required|numeric|min:0',
//             'payment_status' => 'required|string',
//             'coupon' => 'nullable|numeric',
//         ]);

//         // Create the order
//         $order = Order::create($validated);

//         return redirect()->route('order.index')->with('success', 'Order created successfully!');
//     }


public function store(Request $request)
{
    // Validate the request
    $validated = $request->validate([
        'user_id' => 'required|exists:users,id',
        'first_name' => 'required|string|max:255',
        'last_name' => 'required|string|max:255',
        'email' => 'required|email',
        'phone' => 'required|string|max:20',
        'address1' => 'required|string|max:255',
        'address2' => 'nullable|string|max:255',
        'country' => 'required|string|max:100',
        'post_code' => 'nullable|string|max:20',
        'city' => 'required|string|max:100',
        'region_state' => 'required|string|max:100',
        'payment_method' => 'required|string|in:cash_on_delivery,credit_card',
        'sub_total' => 'required|numeric|min:0',
        'quantity' => 'required|integer|min:0',
        'delivery_charge' => 'nullable|numeric|min:0',
        'total_amount' => 'required|numeric|min:0',
        'coupon' => 'nullable|numeric',
    ]);

    // Set status based on your business logic
    $validated['status'] = 'new'; // Changed from 'pending' to 'new'
   $paymentStatus = 'pending'; // default

if ($request->payment_method === 'cash_on_delivery') {
    $paymentStatus = 'unpaid';
} elseif ($request->payment_method === 'credit_card') {
    // For card payments, you might want to set as 'pending' until verified
    $paymentStatus = 'pending';
} elseif ($request->payment_method === 'paypal') {
    // PayPal payments might be marked differently
    $paymentStatus = 'pending';
}

// Add to validated data
$validated['payment_status'] = $paymentStatus;
    // Create the order
    $order = Order::create($validated);


    return redirect()->route('frontend.index')->with('success', 'Order placed successfully!');
}



          public function show(Order $order)
        {
            $settings = Setting::pluck("value", "setting_name")->toArray();
            return view("admin.order.show", compact("order", "settings"));
        }

          public function edit(Order $order)
        {
            $settings = Setting::pluck("value", "setting_name")->toArray();
            return view("admin.order.edit", compact("order", "settings"));
        }

  public function update(Request $request, Order $order)
{
    // Validate input
    $request->validate([
        'status'         => 'nullable|string|in:new,processing,shipped,delivered,canceled',
        'payment_status' => 'nullable|string|in:paid,unpaid',
        'first_name'     => 'nullable|string',
        'last_name'      => 'nullable|string',
        'address1'       => 'nullable|string',
        'address2'       => 'nullable|string',
        'phone'          => 'nullable|numeric',
        'post_code'      => 'nullable|string',
        'email'          => 'nullable|email',
        'coupon'         => 'nullable|numeric'
    ]);

    try {
        // Update fields if provided
        $order->status         = $request->status ?? $order->status;
        $order->payment_status = $request->payment_status ?? $order->payment_status;
        $order->first_name     = $request->first_name ?? $order->first_name;
        $order->last_name      = $request->last_name ?? $order->last_name;
        $order->address1       = $request->address1 ?? $order->address1;
        $order->address2       = $request->address2 ?? $order->address2;
        $order->phone          = $request->phone ?? $order->phone;
        $order->post_code      = $request->post_code ?? $order->post_code;
        $order->email          = $request->email ?? $order->email;
        $order->coupon         = $request->coupon ?? $order->coupon;

        // Recalculate total if coupon changed
        if ($request->has('coupon')) {
            $order->total_amount = $order->sub_total + ($order->order_cost ?? 0) - $order->coupon;
        }

        $order->save();

        // Optional: notify admin if status changed
        if ($request->has('status')) {
            $admin = User::where('role', 'admin')->first();
            $details = [
                'title'     => "Order #{$order->order_number} updated",
                'actionURL' => route('order.show', $order->id),
                'fas'       => 'fa-file-alt'
            ];
            Notification::send($admin, new StatusNotification($details));
        }

        return redirect()->back()->with('success', 'Order updated successfully.');

    } catch (\Exception $e) {
        return back()->with('error', 'Error updating order: ' . $e->getMessage());
    }



}

public function destroy(Order $order)
{
    try {
        // Optional: remove associated cart items if they exist
        Cart::where('order_id', $order->id)->delete();

        // Delete the order
        $order->delete();

        return redirect()->back()->with('success', 'Order deleted successfully.');

    } catch (\Exception $e) {
        return redirect()->back()->with('error', 'Error deleting order: ' . $e->getMessage());
    }
}



}
