@extends('frontend.layouts.app')

@section('title', $category->name . ' Products')

@section('content')
    <!-- Start Breadcrumbs -->
    <div class="breadcrumbs">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-lg-6 col-md-6 col-12">
                    <div class="breadcrumbs-content">
                        <h1 class="page-title">{{ $category->name }}</h1>
                        @if($category->parent)
                            <p class="category-description">{{ $category->parent->name }} &raquo; {{ $category->name }}</p>
                        @endif
                    </div>
                </div>
                <div class="col-lg-6 col-md-6 col-12">
                    <ul class="breadcrumb-nav">
                        <li><a href="{{ route('frontend.index') }}"><i class="lni lni-home"></i> Home</a></li>
                        @if($category->parent)
                            <li><a href="{{ route('category.products', $category->parent->slug) }}">{{ $category->parent->name }}</a></li>
                        @endif
                        <li>{{ $category->name }}</li>
                    </ul>
                </div>
            </div>
        </div>
    </div>
    <!-- End Breadcrumbs -->

    <!-- Start Product Grids -->
    <section class="product-grids section">
        <div class="container">
            <div class="row">
                <div class="col-lg-3 col-12">
                    <!-- Start Product Sidebar -->
                    <div class="product-sidebar">
                        <!-- Start Single Widget -->
                        <div class="single-widget search">
                            <h3>Search Products</h3>
                            <form action="{{ route('category.products', $category->slug) }}" method="GET">
                                <input type="text" name="search" placeholder="Search in {{ $category->name }}..."
                                    value="{{ request('search') }}">
                                <button type="submit"><i class="lni lni-search-alt"></i></button>
                            </form>
                        </div>
                        <!-- End Single Widget -->

                        <!-- Start Single Widget -->
                        {{-- <div class="single-widget">
                            <h3>All Categories</h3>
                            <ul class="list">
                                @foreach($categories as $cat)
                                <li>
                                    <a href="{{ route('category.products', $cat->slug) }}">{{ $cat->name }}</a>
                                    <span>({{ $cat->products_count }})</span>

                                    @if($cat->children->count() > 0)
                                        <ul class="sub-categories">
                                            @foreach($cat->children as $child)
                                            <li>
                                                <a href="{{ route('category.products', $child->slug) }}">{{ $child->name }}</a>
                                                <span>({{ $child->products_count }})</span>
                                            </li>
                                            @endforeach
                                        </ul>
                                    @endif
                                </li>
                                @endforeach
                            </ul>
                        </div> --}}
                        <!-- End Single Widget -->

                        <!-- Price Filter Widget -->
                        <div class="single-widget range">
                            <h3>Price Range</h3>
                            <div id="price-slider" class="range-slider">
                                <div class="price-input">
                                    <div class="field">
                                        <span>Min</span>
                                        <input type="number" class="input-min" value="0">
                                    </div>
                                    <div class="separator">-</div>
                                    <div class="field">
                                        <span>Max</span>
                                        <input type="number" class="input-max" value="1000">
                                    </div>
                                </div>
                                <div class="slider">
                                    <div class="progress"></div>
                                </div>
                                <div class="range-input">
                                    <input type="range" class="range-min" min="0" max="10000" value="0" step="100">
                                    <input type="range" class="range-max" min="0" max="10000" value="1000" step="100">
                                </div>
                                <button type="button" class="btn btn-primary btn-sm mt-3" id="apply-price-filter">Apply</button>
                            </div>
                        </div>
                        <!-- End Price Filter Widget -->
                    </div>
                    <!-- End Product Sidebar -->
                </div>
                <div class="col-lg-9 col-12">
                    <div class="product-grids-head">
                        <div class="product-grid-topbar">
                            <div class="row align-items-center">
                                <div class="col-lg-7 col-md-8 col-12">
                                    <div class="product-sorting">
                                        <label for="sorting">Sort by:</label>
                                        <select class="form-control" id="sorting" onchange="window.location.href=this.value">
                                            <option value="{{ route('category.products', $category->slug) }}?sort=default"
                                                {{ request('sort') == 'default' ? 'selected' : '' }}>Default</option>
                                            <option value="{{ route('category.products', $category->slug) }}?sort=price_low_high"
                                                {{ request('sort') == 'price_low_high' ? 'selected' : '' }}>Price: Low to High</option>
                                            <option value="{{ route('category.products', $category->slug) }}?sort=price_high_low"
                                                {{ request('sort') == 'price_high_low' ? 'selected' : '' }}>Price: High to Low</option>
                                            <option value="{{ route('category.products', $category->slug) }}?sort=rating"
                                                {{ request('sort') == 'rating' ? 'selected' : '' }}>Average Rating</option>
                                            <option value="{{ route('category.products', $category->slug) }}?sort=popularity"
                                                {{ request('sort') == 'popularity' ? 'selected' : '' }}>Popularity</option>
                                            <option value="{{ route('category.products', $category->slug) }}?sort=newest"
                                                {{ request('sort') == 'newest' ? 'selected' : '' }}>Newest Arrivals</option>
                                        </select>
                                        <h3 class="total-show-product">Showing: <span>{{ $products->firstItem() }} - {{ $products->lastItem() }} of {{ $products->total() }} items</span></h3>
                                    </div>
                                </div>
                                <div class="col-lg-5 col-md-4 col-12">
                                    <nav>
                                        <div class="nav nav-tabs" id="nav-tab" role="tablist">
                                            <button class="nav-link active" id="nav-grid-tab" data-bs-toggle="tab"
                                                data-bs-target="#nav-grid" type="button" role="tab"
                                                aria-controls="nav-grid" aria-selected="true">
                                                <i class="lni lni-grid-alt"></i>
                                            </button>
                                            <button class="nav-link" id="nav-list-tab" data-bs-toggle="tab"
                                                data-bs-target="#nav-list" type="button" role="tab"
                                                aria-controls="nav-list" aria-selected="false">
                                                <i class="lni lni-list"></i>
                                            </button>
                                        </div>
                                    </nav>
                                </div>
                            </div>
                        </div>

                        <div class="tab-content" id="nav-tabContent">
                            <!-- Grid View -->
                            <div class="tab-pane fade show active" id="nav-grid" role="tabpanel" aria-labelledby="nav-grid-tab">
                                <div class="row">
                                    @forelse($products as $product)
                                    <div class="col-lg-4 col-md-6 col-12">
                                        <!-- Start Single Product -->
                                        <div class="single-product">
                                            <div class="product-image">
                                                <img src="{{  asset('uploads/product/' . $product->photo) }}" alt="#" style="height: 200px; object-fit: cover; width: 100%;">
                                                @if($product->compare_price)
                                                    <span class="sale-tag">-{{ round(($product->compare_price - $product->price) / $product->compare_price * 100) }}%</span>
                                                @endif
                                                <div class="button">
                                                    <a href="{{ route('product-detail',$product->slug) }}" class="btn">
                                                        <i class="lni lni-cart"></i> Add to Cart
                                                    </a>
                                                </div>
                                            </div>
                                            <div class="product-info">
                                                <span class="category">   {{ optional($product->brand)->title }}</span>
                                                <h4 class="title">
                                                    <a href="{{ route('product-detail',$product->slug) }}">{{ $product->title }}</a>
                                                </h4>
                                                {{-- <ul class="review">
                                                    @for ($i = 1; $i <= 5; $i++)
                                                        @if ($i <= round($product->reviews_avg_rating))
                                                            <li><i class="lni lni-star-filled"></i></li>
                                                        @else
                                                            <li><i class="lni lni-star"></i></li>
                                                        @endif
                                                    @endfor
                                                    <li><span>{{ $product->reviews_count }} Review(s)</span></li>
                                                </ul> --}}
                                                <div class="price">
                                                    <span>${{ number_format($product->price, 2) }}</span>
                                                    @if($product->compare_price)
                                                        <span class="discount-price">${{ number_format($product->compare_price, 2) }}</span>
                                                    @endif
                                                </div>
                                            </div>
                                        </div>
                                        <!-- End Single Product -->
                                    </div>
                                    @empty
                                    <div class="col-12">
                                        <div class="alert alert-info">No products found in this category.</div>
                                    </div>
                                    @endforelse
                                </div>

                                <!-- Pagination -->
                                @if($products->hasPages())
                                <div class="row">
                                    <div class="col-12">
                                        <div class="pagination left">
                                            {{ $products->links('vendor.pagination.custom') }}
                                        </div>
                                    </div>
                                </div>
                                @endif
                            </div>

                            <!-- List View -->
                            <div class="tab-pane fade" id="nav-list" role="tabpanel" aria-labelledby="nav-list-tab">
                                <div class="row">
                                    @forelse($products as $product)
                                    <div class="col-12">
                                        <!-- Start Single Product -->
                                        <div class="single-product">
                                            <div class="row align-items-center">
                                                <div class="col-lg-4 col-md-4 col-12">
                                                    <div class="product-image">
                                                       <img src="{{  asset('uploads/product/' . $product->photo) }}" alt="#" style="height: 200px; object-fit: cover; width: 100%;">
                                                        @if($product->compare_price)
                                                            <span class="sale-tag">-{{ round(($product->compare_price - $product->price) / $product->compare_price * 100) }}%</span>
                                                        @endif
                                                        <div class="button">
                                                            <a href="{{ route('product-detail',$product->slug) }}" class="btn">
                                                                <i class="lni lni-cart"></i> Add to Cart
                                                            </a>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="col-lg-8 col-md-8 col-12">
                                                    <div class="product-info">
                                                        <span class="category">   {{ optional($product->brand)->title }}</span>
                                                        <h4 class="title">
                                                            <a href="{{ route('product-detail',$product->slug) }}">{{ $product->title }}</a>
                                                        </h4>
                                                        {{-- <ul class="review">
                                                            @for ($i = 1; $i <= 5; $i++)
                                                                @if ($i <= round($product->reviews_avg_rating))
                                                                    <li><i class="lni lni-star-filled"></i></li>
                                                                @else
                                                                    <li><i class="lni lni-star"></i></li>
                                                                @endif
                                                            @endfor
                                                            <li><span>{{ $product->reviews_count }} Review(s)</span></li>
                                                        </ul> --}}
                                                        <div class="price">
                                                            <span>${{ number_format($product->price, 2) }}</span>
                                                            @if($product->compare_price)
                                                                <span class="discount-price">${{ number_format($product->compare_price, 2) }}</span>
                                                            @endif
                                                        </div>
                                                        <p class="product-description">{{ Str::limit($product->short_description, 150) }}</p>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <!-- End Single Product -->
                                    </div>
                                    @empty
                                    <div class="col-12">
                                        <div class="alert alert-info">No products found in this category.</div>
                                    </div>
                                    @endforelse
                                </div>

                                <!-- Pagination -->
                                @if($products->hasPages())
                                <div class="row">
                                    <div class="col-12">
                                        <div class="pagination left">
                                            {{ $products->links('vendor.pagination.custom') }}
                                        </div>
                                    </div>
                                </div>
                                @endif
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <!-- End Product Grids -->
@endsection

@push('styles')
<style>
    .range-slider {
        width: 100%;
        margin: 15px 0 30px 0;
    }

    .price-input {
        display: flex;
        margin: 10px 0 20px;
    }

    .price-input .field {
        display: flex;
        align-items: center;
    }

    .field input {
        width: 70px;
        height: 30px;
        margin-left: 10px;
        border: 1px solid #ddd;
        border-radius: 4px;
        text-align: center;
    }

    .price-input .separator {
        width: 30px;
        display: flex;
        align-items: center;
        justify-content: center;
    }

    .slider {
        height: 5px;
        background: #ddd;
        border-radius: 5px;
        position: relative;
    }

    .slider .progress {
        height: 5px;
        background: #2563eb;
        border-radius: 5px;
        position: absolute;
        left: 25%;
        right: 25%;
    }

    .range-input {
        position: relative;
    }

    .range-input input {
        position: absolute;
        top: -5px;
        height: 5px;
        width: 100%;
        background: none;
        pointer-events: none;
        -webkit-appearance: none;
    }

    input[type="range"]::-webkit-slider-thumb {
        height: 17px;
        width: 17px;
        background: #2563eb;
        pointer-events: auto;
        -webkit-appearance: none;
        border-radius: 50%;
    }

    .sub-categories {
        padding-left: 20px;
        margin-top: 5px;
    }

    .product-description {
        margin-top: 10px;
        color: #666;
        font-size: 14px;
    }
</style>
@endpush

@push('scripts')
<script>
    // Price Range Slider
    const rangeInput = document.querySelectorAll(".range-input input"),
        priceInput = document.querySelectorAll(".price-input input"),
        progress = document.querySelector(".slider .progress");

    let priceGap = 100;

    priceInput.forEach(input => {
        input.addEventListener("input", e => {
            let minVal = parseInt(priceInput[0].value),
                maxVal = parseInt(priceInput[1].value);

            if ((maxVal - minVal >= priceGap) && maxVal <= 10000) {
                if (e.target.className === "input-min") {
                    rangeInput[0].value = minVal;
                    progress.style.left = (minVal / rangeInput[0].max) * 100 + "%";
                } else {
                    rangeInput[1].value = maxVal;
                    progress.style.right = 100 - (maxVal / rangeInput[1].max) * 100 + "%";
                }
            }
        });
    });

    rangeInput.forEach(input => {
        input.addEventListener("input", e => {
            let minVal = parseInt(rangeInput[0].value),
                maxVal = parseInt(rangeInput[1].value);

            if (maxVal - minVal < priceGap) {
                if (e.target.className === "range-min") {
                    rangeInput[0].value = maxVal - priceGap;
                } else {
                    rangeInput[1].value = minVal + priceGap;
                }
            } else {
                priceInput[0].value = minVal;
                priceInput[1].value = maxVal;
                progress.style.left = (minVal / rangeInput[0].max) * 100 + "%";
                progress.style.right = 100 - (maxVal / rangeInput[1].max) * 100 + "%";
            }
        });
    });

    // Apply Price Filter
    document.getElementById('apply-price-filter').addEventListener('click', function() {
        const minPrice = document.querySelector('.input-min').value;
        const maxPrice = document.querySelector('.input-max').value;
        const url = new URL(window.location.href);

        url.searchParams.set('min_price', minPrice);
        url.searchParams.set('max_price', maxPrice);

        window.location.href = url.toString();
    });

    // Initialize price inputs from URL if available
    document.addEventListener('DOMContentLoaded', function() {
        const urlParams = new URLSearchParams(window.location.search);
        const minPrice = urlParams.get('min_price') || 0;
        const maxPrice = urlParams.get('max_price') || 1000;

        document.querySelector('.input-min').value = minPrice;
        document.querySelector('.input-max').value = maxPrice;
        document.querySelector('.range-min').value = minPrice;
        document.querySelector('.range-max').value = maxPrice;

        progress.style.left = (minPrice / 10000) * 100 + "%";
        progress.style.right = 100 - (maxPrice / 10000) * 100 + "%";
    });
</script>
@endpush
