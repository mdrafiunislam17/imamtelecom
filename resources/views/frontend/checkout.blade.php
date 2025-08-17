@extends('frontend.layouts.app')

@section('title', 'Checkout')

@section('content')
<!-- Breadcrumbs -->
<div class="breadcrumbs">
    <div class="container">
        <div class="row align-items-center">
            <div class="col-lg-6 col-md-6 col-12">
                <div class="breadcrumbs-content">
                    <h1 class="page-title">Checkout</h1>
                </div>
            </div>
            <div class="col-lg-6 col-md-6 col-12">
                <ul class="breadcrumb-nav">
                    <li><a href="{{ route('frontend.index') }}"><i class="lni lni-home"></i> Home</a></li>
                    <li><a href="#">Shop</a></li>
                    <li>Checkout</li>
                </ul>
            </div>
        </div>
    </div>
</div>

<!-- Checkout Form -->
<section class="checkout-wrapper section">
    <div class="container">
        <div class="row justify-content-center">
            <form id="checkoutForm" action="{{ route('order.store') }}" method="POST">
                @csrf

                @php
                    $shipping = 0.00;
                    $totalPayable = $totalPrice + $shipping - $totalDiscount;
                @endphp

                <!-- Hidden Inputs -->
                <input type="hidden" name="user_id" value="{{ auth()->id() }}">
                <input type="hidden" name="sub_total" value="{{ $totalPrice }}">
                <input type="hidden" name="delivery_charge" value="{{ $shipping }}">
                <input type="hidden" name="quantity" value="{{ $cartQuantity }}">
                <input type="hidden" name="total_amount" value="{{ $totalPayable }}">
                <input type="hidden" name="payment_method" value="cash_on_delivery">
                <input type="hidden" name="status" value="pending">
                <input type="hidden" name="payment_status" value="unpaid">
                @if($totalDiscount > 0)
                <input type="hidden" name="coupon" value="{{ $totalDiscount }}">
                @endif

                <div class="row">
                    <!-- Left Side: User Details -->
                    <div class="col-lg-8">
                        <div class="checkout-steps-form-style-1">
                            <h4 class="mb-3">Your Personal Details</h4>
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <input type="text" name="first_name" class="form-control" placeholder="First Name" required value="{{ auth()->user()->first_name ?? '' }}">
                                </div>
                                <div class="col-md-6">
                                    <input type="text" name="last_name" class="form-control" placeholder="Last Name" required value="{{ auth()->user()->last_name ?? '' }}">
                                </div>
                                <div class="col-md-6">
                                    <input type="email" name="email" class="form-control" placeholder="Email Address" required value="{{ auth()->user()->email ?? '' }}">
                                </div>
                                <div class="col-md-6">
                                    <input type="tel" name="phone" class="form-control" placeholder="Phone Number" required value="{{ auth()->user()->phone ?? '' }}">
                                </div>
                                <div class="col-md-12">
                                    <input type="text" name="address1" class="form-control" placeholder="Mailing Address" required value="{{ auth()->user()->address ?? '' }}">
                                </div>
                                <div class="col-md-6">
                                    <input type="text" name="city" class="form-control" placeholder="City" required>
                                </div>
                                <div class="col-md-6">
                                    <input type="text" name="post_code" class="form-control" placeholder="Post Code" required>
                                </div>
                                <div class="col-md-6">
                                    <input type="text" name="country" class="form-control" placeholder="Country" required>
                                     {{-- <input type="hidden" name="status" class="form-control" value="new" > --}}

                                </div>
                                <div class="col-md-6">
                                    <select name="region_state" class="form-control" required>
                                        <option value="">Select Region/State</option>
                                        <option value="1">Option 01</option>
                                        <option value="2">Option 02</option>
                                        <option value="3">Option 03</option>
                                        <option value="4">Option 04</option>
                                        <option value="5">Option 05</option>
                                    </select>
                                </div>

                                <!-- Payment Method Selection (if needed) -->
                                <div class="col-md-12 mt-3">
                                    <h5>Payment Method</h5>
                                    <div class="form-check">
                                        <input class="form-check-input" type="radio" name="payment_method" id="cod" value="cash_on_delivery" checked>
                                        <label class="form-check-label" for="cod">
                                            Cash on Delivery
                                        </label>
                                    </div>
                                    {{-- <div class="form-check">
                                        <input class="form-check-input" type="radio" name="payment_method" id="card" value="credit_card">
                                        <label class="form-check-label" for="card">
                                            Credit Card
                                        </label>
                                    </div> --}}
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Right Side: Pricing Summary -->
                    <div class="col-lg-4">
                        <div class="checkout-sidebar-price-table mt-30 p-4" style="background: #f8f9fa; border-radius: 10px;">
                            <h5 class="mb-3">Order Summary</h5>
                            <div class="d-flex justify-content-between mb-2">
                                <span>Subtotal:</span>
                                <span>${{ number_format($totalPrice, 2) }}</span>
                            </div>
                            <div class="d-flex justify-content-between mb-2">
                                <span>Shipping:</span>
                                <span>${{ number_format($shipping, 2) }}</span>
                            </div>
                            @if($totalDiscount > 0)
                            <div class="d-flex justify-content-between mb-2">
                                <span>Discount:</span>
                                <span>-${{ number_format($totalDiscount, 2) }}</span>
                            </div>
                            @endif
                            <hr>
                            <div class="d-flex justify-content-between fw-bold mb-3">
                                <span>Total Payable:</span>
                                <span>${{ number_format($totalPayable, 2) }}</span>
                            </div>
                            <button type="submit" class="btn btn-success w-100">Place Order</button>
                        </div>
                    </div>
                </div>
            </form>
        </div>
    </div>
</section>
@endsection

@push('styles')
<style>
    .checkout-wrapper .form-control {
        border-radius: 8px;
        padding: 10px 15px;
    }
    .checkout-sidebar-price-table .btn-success {
        background-color: #28a745;
        border: none;
        font-weight: bold;
        font-size: 16px;
    }
    .form-check-input {
        margin-right: 8px;
    }
</style>
@endpush
