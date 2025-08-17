@extends('frontend.layouts.app')

@section('title', 'Cart')

@section('content')

<!-- Start Breadcrumbs -->
<div class="breadcrumbs">
    <div class="container">
        <div class="row align-items-center">
            <div class="col-lg-6 col-md-6 col-12">
                <div class="breadcrumbs-content">
                    <h1 class="page-title">Cart</h1>
                </div>
            </div>
            <div class="col-lg-6 col-md-6 col-12">
                <ul class="breadcrumb-nav">
                    <li><a href="{{ route('frontend.index') }}"><i class="lni lni-home"></i> Home</a></li>
                    <li><a href="#">Shop</a></li>
                    <li>Cart</li>
                </ul>
            </div>
        </div>
    </div>
</div>
<!-- End Breadcrumbs -->

<!-- Shopping Cart -->
<div class="shopping-cart section">
    <div class="container">
        <div class="cart-list-head">
            <!-- Cart List Title -->
            <div class="cart-list-title">
                <div class="row">
                    <div class="col-lg-1 col-md-1 col-12"></div>
                    <div class="col-lg-4 col-md-3 col-12"><p>Product Name</p></div>
                    <div class="col-lg-2 col-md-2 col-12"><p>Quantity</p></div>
                    <div class="col-lg-2 col-md-2 col-12"><p>Subtotal</p></div>
                    <div class="col-lg-2 col-md-2 col-12"><p>Discount</p></div>
                    <div class="col-lg-1 col-md-2 col-12"><p>Remove</p></div>
                </div>
            </div>
            <!-- End Cart List Title -->

            <!-- Cart Items -->
            @forelse($cartItems as $item)
            <div class="cart-single-list">
                <div class="row align-items-center">
                    <div class="col-lg-1 col-md-1 col-12">
                        <a href="#">
                            <img src="{{  asset('uploads/product/' . $item->photo) }}" alt="{{ $item->product->name }}">
                        </a>
                    </div>
                    <div class="col-lg-4 col-md-3 col-12">
                        <h5 class="product-name">
                            <a href="#">
                                {{ $item->product->title }}
                            </a>
                        </h5>
                        <p class="product-des">
                            {{-- <span><em>Type:</em> {{ $item->product->type ?? 'N/A' }}</span>
                            <span><em>Color:</em> {{ $item->product->color ?? 'N/A' }}</span>
                        </p> --}}
                    </div>
                    <div class="col-lg-2 col-md-2 col-12">
                        <div class="count-input">
                            <select class="form-control quantity" data-id="{{ $item->id }}">
                                @for($i = 1; $i <= 10; $i++)
                                    <option value="{{ $i }}" {{ $i == $item->quantity ? 'selected' : '' }}>{{ $i }}</option>
                                @endfor
                            </select>
                        </div>
                    </div>
                    <div class="col-lg-2 col-md-2 col-12">
                        <p>${{ number_format($item->product->price * $item->quantity, 2) }}</p>
                    </div>
                    <div class="col-lg-2 col-md-2 col-12">
                        <p>${{ number_format($item->discount ?? 0, 2) }}</p>
                    </div>
                  <div class="col-lg-1 col-md-2 col-12">
                    <form action="{{ route('cart.remove') }}" method="POST">
                        @csrf
                        <input type="hidden" name="id" value="{{ $item->id }}">
                        <button type="submit" class="btn btn-link p-0 m-0">
                            <i class="lni lni-close"></i>
                        </button>
                    </form>
                </div>

                </div>
            </div>
            @empty
            <p class="text-center">Your cart is empty.</p>
            @endforelse
            <!-- End Cart Items -->
        </div>

        <div class="row">
            <div class="col-12">
                <!-- Total Amount -->
                <div class="total-amount">
                    <div class="row">
                        <div class="col-lg-8 col-md-6 col-12">
                            <div class="left">
                                <div class="coupon">
                                    <form action="#" method="POST">
                                        @csrf
                                        <input name="coupon" placeholder="Enter Your Coupon">
                                        <div class="button">
                                            <button class="btn" type="submit">Apply Coupon</button>
                                        </div>
                                    </form>
                                </div>
                            </div>
                        </div>
                        <div class="col-lg-4 col-md-6 col-12">
                            <div class="right">
                                <ul>
                                    <li>Cart Subtotal <span>${{ number_format($totalPrice, 2) }}</span></li>
                                    <li>Shipping <span>Free</span></li>
                                    <li>You Save <span>${{ number_format($totalDiscount, 2) }}</span></li>
                                    <li class="last">You Pay <span>${{ number_format($totalPrice - $totalDiscount, 2) }}</span></li>
                                </ul>
                                <div class="button">
                                    <a href="#" class="btn">Checkout</a>
                                    <a href="#" class="btn btn-alt">Continue Shopping</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <!--/ End Total Amount -->
            </div>
        </div>
    </div>
</div>
<!--/ End Shopping Cart -->

@endsection

@push('styles')
<style>
/* Add any custom CSS here */
</style>
@endpush

@push('scripts')
<script>
// Optional: AJAX for quantity update or remove
</script>
@endpush
