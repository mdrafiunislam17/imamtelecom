@extends("admin.layouts.master")
@section("title", "Warrnty")
@section("content")




<div class="container my-5">
    <h3 class="mb-4">Warranty Details</h3>

    <div class="card">
        <div class="card-body">
            <p><strong>Name:</strong> {{ $warranty->name }}</p>
            <p><strong>Phone:</strong> {{ $warranty->phone }}</p>
            <p><strong>Email:</strong> {{ $warranty->email ?? 'N/A' }}</p>
            <p><strong>Product:</strong> {{ $warranty->product_name }}</p>
            <p><strong>Serial Number:</strong> {{ $warranty->serial_number }}</p>
            <p><strong>Shop Name:</strong> {{ $warranty->shop_name ?? 'N/A' }}</p>
            <p><strong>District:</strong> {{ $warranty->district }}</p>
            <p><strong>Thana:</strong> {{ $warranty->thana ?? 'N/A' }}</p>
            <p><strong>Postcode:</strong> {{ $warranty->postcode ?? 'N/A' }}</p>
            <p><strong>Street Address:</strong> {{ $warranty->street_address ?? 'N/A' }}</p>
            <p><strong>Invoice:</strong>
                @if($warranty->invoice)
                    <a href="{{ asset('uploads/invoices/'.$warranty->invoice) }}" target="_blank">View/Download</a>
                @else
                    N/A
                @endif
            </p>
            <p><strong>Registered At:</strong> {{ $warranty->created_at->format('d M Y, h:i A') }}</p>
        </div>
    </div>

    <a href="{{ route('warranty.index') }}" class="btn btn-secondary mt-3">Back to List</a>
</div>

@endsection



<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script>



</script>


