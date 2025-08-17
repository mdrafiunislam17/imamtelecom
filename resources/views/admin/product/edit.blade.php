@extends("admin.layouts.master")
@section("title", "Edit Product")
@section("content")

<div class="card">
    <h5 class="card-header">Edit Product</h5>
    <div class="card-body">
        <form method="post" action="{{ route('product.update', $product->id) }}" enctype="multipart/form-data">
            @csrf
            @method('PUT')

            <div class="form-group">
                <label for="inputTitle" class="col-form-label">Title <span class="text-danger">*</span></label>
                <input id="inputTitle" type="text" name="title" value="{{ old('title', $product->title) }}" class="form-control">
                @error('title')
                <span class="text-danger">{{ $message }}</span>
                @enderror
            </div>

            <div class="form-group">
                <label for="summary" class="col-form-label">Summary <span class="text-danger">*</span></label>
                <textarea class="form-control" id="summary" name="summary">{{ old('summary', $product->summary) }}</textarea>
                @error('summary')
                <span class="text-danger">{{ $message }}</span>
                @enderror
            </div>

            <div class="form-group">
                <label for="description" class="col-form-label">Description <span class="text-danger">*</span></label>
                <textarea class="form-control" id="description" name="description">{{ old('description', $product->description) }}</textarea>
                @error('description')
                    <span class="text-danger">{{ $message }}</span>
                @enderror
            </div>

            <div class="form-group">
                <label for="is_featured">Is Featured</label><br>
                <input type="checkbox" name='is_featured' id='is_featured' value='1' {{ $product->is_featured ? 'checked' : '' }}> Yes
            </div>

            <div class="form-group">
                <label for="cat_id">Category <span class="text-danger">*</span></label>
                <select name="cat_id" id="cat_id" class="form-control">
                    <option value="">--Select any category--</option>
                    @foreach($categories as $cat_data)
                        <option value="{{ $cat_data->id }}" {{ $product->cat_id == $cat_data->id ? 'selected' : '' }}>{{ $cat_data->title }}</option>
                    @endforeach
                </select>
            </div>

            <div class="form-group d-none" id="child_cat_div">
                <label for="child_cat_id">Sub Category</label>
                <select name="child_cat_id" id="child_cat_id" class="form-control">
                    <option value="">--Select any category--</option>
                    @if($product->child_cat_id)
                        <option value="{{ $product->child_cat_id }}" selected>{{ $product->childCategory->title }}</option>
                    @endif
                </select>
            </div>

            <div class="form-group">
                <label for="price" class="col-form-label">Price(NRS) <span class="text-danger">*</span></label>
                <input id="price" type="number" name="price" value="{{ old('price', $product->price) }}" class="form-control">
                @error('price')
                <span class="text-danger">{{ $message }}</span>
                @enderror
            </div>

            <div class="form-group">
                <label for="discount" class="col-form-label">Discount(%)</label>
                <input id="discount" type="number" name="discount" min="0" max="100" value="{{ old('discount', $product->discount) }}" class="form-control">
                @error('discount')
                <span class="text-danger">{{ $message }}</span>
                @enderror
            </div>

            <div class="form-group">
                <label for="warranty" class="col-form-label">Warranty (in months)</label>
                <input id="warranty" type="text" name="warranty" min="0" value="{{ old('warranty', $product->warranty) }}" class="form-control">
                @error('warranty')
                <span class="text-danger">{{ $message }}</span>
                @enderror
            </div>

            <div class="form-group">
                <label for="size">Size</label>
                <select name="size" class="form-control">
                    <option value="S" {{ $product->size == 'S' ? 'selected' : '' }}>Small (S)</option>
                    <option value="M" {{ $product->size == 'M' ? 'selected' : '' }}>Medium (M)</option>
                    <option value="L" {{ $product->size == 'L' ? 'selected' : '' }}>Large (L)</option>
                    <option value="XL" {{ $product->size == 'XL' ? 'selected' : '' }}>Extra Large (XL)</option>
                </select>
            </div>

            <div class="form-group">
                <label for="brand_id">Brand</label>
                <select name="brand_id" class="form-control">
                    <option value="">--Select Brand--</option>
                    @foreach($brands as $brand)
                        <option value="{{ $brand->id }}" {{ $product->brand_id == $brand->id ? 'selected' : '' }}>{{ $brand->title }}</option>
                    @endforeach
                </select>
            </div>

            <div class="form-group">
                <label for="condition">Condition</label>
                <select name="condition" class="form-control">
                    <option value="">--Select Condition--</option>
                    <option value="default" {{ $product->condition == 'default' ? 'selected' : '' }}>Default</option>
                    <option value="new" {{ $product->condition == 'new' ? 'selected' : '' }}>New</option>
                    <option value="hot" {{ $product->condition == 'hot' ? 'selected' : '' }}>Hot</option>
                </select>
            </div>

            <div class="form-group">
                <label for="quantity">Quantity <span class="text-danger">*</span></label>
                <input id="quantity" type="number" name="stock" min="0" value="{{ old('stock', $product->stock) }}" class="form-control">
                @error('stock')
                <span class="text-danger">{{ $message }}</span>
                @enderror
            </div>

            <div class="form-group">
                <label for="photo" class="col-form-label">Photo</label>
                <div class="input-group">
                    <input id="photo" class="form-control" type="file" name="photo">
                </div>
                @if($product->photo)
                    <img src="{{ asset('uploads/product/' . $product->photo) }}" alt="" style="height: 100px; margin-top: 10px;">
                @endif
                @error('photo')
                    <span class="text-danger">{{ $message }}</span>
                @enderror
            </div>

            <div class="form-group">
                <label for="status" class="col-form-label">Status <span class="text-danger">*</span></label>
                <select name="status" class="form-control">
                    <option value="active" {{ $product->status == 'active' ? 'selected' : '' }}>Active</option>
                    <option value="inactive" {{ $product->status == 'inactive' ? 'selected' : '' }}>Inactive</option>
                </select>
                @error('status')
                <span class="text-danger">{{ $message }}</span>
                @enderror
            </div>

            <div class="form-group mb-3">
                <button type="reset" class="btn btn-warning">Reset</button>
                <button class="btn btn-success" type="submit">Update</button>
            </div>
        </form>
    </div>
</div>

@endsection

@push('scripts')
    <script src="https://cdnjs.cloudflare.com/ajax/libs/tinymce/6.8.2/tinymce.min.js" referrerpolicy="origin"></script>
    <script>
        tinymce.init({ selector:'#description', height:300, plugins:'advlist autolink lists link image charmap print preview anchor', toolbar:'undo redo | formatselect | bold italic backcolor | alignleft aligncenter alignright alignjustify | bullist numlist outdent indent | removeformat | image link', menubar:false });
        tinymce.init({ selector:'#summary', height:300, plugins:'advlist autolink lists link image charmap print preview anchor', toolbar:'undo redo | formatselect | bold italic backcolor | alignleft aligncenter alignright alignjustify | bullist numlist outdent indent | removeformat | image link', menubar:false });
    </script>
@endpush
