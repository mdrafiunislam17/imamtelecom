@extends("admin.layouts.master")
@section("title", "Warrnty")
@section("content")

<div class="container my-5">
    <h3 class="mb-4">All Warranty Registrations</h3>

    @if(session('success'))
        <div class="alert alert-success">{{ session('success') }}</div>
    @endif

    @if($warranties->count())
        <table class="table table-bordered table-striped">
            <thead class="thead-light">
                <tr>
                    <th>#</th>
                    <th>Name</th>
                    <th>Phone</th>
                    <th>Product</th>
                    <th>Serial Number</th>
                    <th>District</th>
                    <th>Registered At</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                @foreach($warranties as $warranty)
                    <tr>
                        <td>{{ $loop->iteration }}</td>
                        <td>{{ $warranty->name }}</td>
                        <td>{{ $warranty->phone }}</td>
                        <td>{{ $warranty->product_name }}</td>
                        <td>{{ $warranty->serial_number }}</td>
                        <td>{{ $warranty->district }}</td>
                        <td>{{ $warranty->created_at->format('d M Y') }}</td>
                        <td>
                            <a href="{{ route('warranty.show', $warranty->id) }}" class="btn btn-sm btn-info">View</a>
                        </td>
                    </tr>
                @endforeach
            </tbody>
        </table>

        {{ $warranties->links() }} {{-- Pagination --}}
    @else
        <p>No warranty registrations found.</p>
    @endif
</div>

@endsection



<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script>


</script>


