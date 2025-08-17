@extends('admin.layouts.master')
@section('title', 'Create Order')

@section('content')
<div class="card">
    <h5 class="card-header">Create New Order</h5>
    <div class="card-body">
        <form action="{{ route('order.store') }}" method="POST" enctype="multipart/form-data">
            @csrf

            {{-- User Selection --}}
            <div class="form-group">
                <label for="user_id">Select User:</label>
                <select name="user_id" class="form-control" required>
                    <option value="">--Select User--</option>
                    @foreach($users as $user)
                        <option value="{{ $user->id }}">{{ $user->name }} ({{ $user->email }})</option>
                    @endforeach
                </select>
            </div>

            {{-- Personal Info --}}
            <div class="form-row">
                <div class="form-group col-md-6">
                    <label for="first_name">First Name:</label>
                    <input type="text" name="first_name" class="form-control" required>
                </div>
                <div class="form-group col-md-6">
                    <label for="last_name">Last Name:</label>
                    <input type="text" name="last_name" class="form-control" required>
                </div>
            </div>

            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" name="email" class="form-control" required>
            </div>

            <div class="form-group">
                <label for="phone">Phone:</label>
                <input type="text" name="phone" class="form-control" required>
            </div>

            {{-- Address Info --}}
            <div class="form-group">
                <label for="country">Country:</label>
                <input type="text" name="country" class="form-control" required>
            </div>

            <div class="form-group">
                <label for="address1">Address 1:</label>
                <input type="text" name="address1" class="form-control" required>
            </div>

            <div class="form-group">
                <label for="address2">Address 2:</label>
                <input type="text" name="address2" class="form-control">
            </div>

            <div class="form-group">
                <label for="post_code">Post Code:</label>
                <input type="text" name="post_code" class="form-control">
            </div>

            {{-- Coupon --}}
            <div class="form-group">
                <label for="coupon">Coupon (Optional):</label>
                <input type="number" name="coupon" class="form-control">
            </div>

            {{-- Payment and Status --}}
            <div class="form-group">
                <label for="payment_method">Payment Method:</label>
                <select name="payment_method" class="form-control" required>
                    <option value="cod">Cash on Delivery</option>
                    <option value="paypal">PayPal</option>
                </select>
            </div>

            <div class="form-group">
                <label for="status">Status:</label>
                <select name="status" class="form-control">
                    <option value="new" selected>New</option>
                    <option value="process">Process</option>
                    <option value="delivered">Delivered</option>
                    <option value="cancel">Cancel</option>
                </select>
            </div>

            {{-- Order Details --}}
            <div class="form-group">
                <label for="order_number">Order Number:</label>
                <input type="text" name="order_number" class="form-control"
                       value="{{ 'ORD-'.Str::upper(Str::random(10)) }}" readonly>
            </div>

            <div class="form-row">
                <div class="form-group col-md-3">
                    <label for="sub_total">Sub Total:</label>
                    <input type="number" name="sub_total" class="form-control" value="0" required>
                </div>
                <div class="form-group col-md-3">
                    <label for="quantity">Quantity:</label>
                    <input type="number" name="quantity" class="form-control" value="0" required>
                </div>
                <div class="form-group col-md-3">
                    <label for="delivery_charge">Delivery Charge:</label>
                    <input type="number" name="delivery_charge" class="form-control" value="0" required>
                </div>
                <div class="form-group col-md-3">
                    <label for="total_amount">Total Amount:</label>
                    <input type="number" name="total_amount" class="form-control" value="0" required>
                </div>
            </div>

            <div class="form-group">
                <label for="payment_status">Payment Status:</label>
                <select name="payment_status" class="form-control">
                    <option value="unpaid" selected>Unpaid</option>
                    <option value="paid">Paid</option>
                </select>
            </div>

            {{-- Submit Button --}}
            <button type="submit" class="btn btn-success">Create Order</button>
        </form>
    </div>
</div>
@endsection

@push('styles')
<style>
    .order-info, .shipping-info {
        background: #ECECEC;
        padding: 20px;
    }
    .order-info h4, .shipping-info h4 {
        text-decoration: underline;
    }
</style>
@endpush
