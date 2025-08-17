@extends('frontend.layouts.app')

@section('title', $product->title)

@section('content')
<div class="breadcrumbs">
    <div class="container">
        <div class="row align-items-center">
            <div class="col-lg-6 col-md-6 col-12">
                <div class="breadcrumbs-content">
                    <h1 class="page-title">{{ $product->title }}</h1>
                </div>
            </div>
            <div class="col-lg-6 col-md-6 col-12">
                <ul class="breadcrumb-nav">
                    <li><a href="{{ route('frontend.index') }}"><i class="lni lni-home"></i> Home</a></li>
                    <li><a href="{{ route('category.products', $product->cat_info->slug ?? '') }}">
                        {{ $product->cat_info->title ?? 'Category' }}
                    </a></li>
                    <li>{{ $product->title }}</li>
                </ul>
            </div>
        </div>
    </div>
</div>

<section class="item-details section">
    <div class="container">
        <div class="top-area">
            <div class="row align-items-center">
                {{-- Product Image --}}
                <div class="col-lg-6 col-md-12 col-12">
                    <div class="product-images">
                        <main id="gallery">
                            <div class="main-img">
                                <img src="{{  asset('uploads/product/' . $product->photo) }}" id="current" alt="{{ $product->title }}">
                            </div>
                        </main>
                    </div>
                </div>

                {{-- Product Info --}}
                <div class="col-lg-6 col-md-12 col-12">
                    <div class="product-info">
                        <h2 class="title">{{ $product->title }}</h2>
                        <p class="category">
                            <i class="lni lni-tag"></i>
                            {{ $product->cat_info->title ?? 'Uncategorized' }}
                        </p>

                        <h3 class="price">
                            ${{ $product->price }}
                            @if($product->discount)
                                <span>${{ $product->price + $product->discount }}</span>
                            @endif
                        </h3>

                        <p class="info-text">{!! $product->summary  !!}</p>

              <div class="bottom-content mt-4">
                    <div class="row align-items-end">

                        {{-- Add to Cart --}}
                        <div class="col-lg-4 col-md-4 col-12">
                            <form action="{{ route('cart.store') }}" method="POST">
                                @csrf
                                <input type="hidden" name="product_id" value="{{ $product->id }}">
                                <button type="submit"
                                        class="btn btn-success"
                                        style="width: 100%; background-color: #28a745; border-color: #28a745;">
                                    Add to Cart
                                </button>
                            </form>
                        </div>

                        {{-- Wishlist --}}
                        <div class="col-lg-4 col-md-4 col-12">
                            <form action="{{ route('wishlist.store') }}" method="POST">
                                @csrf
                                <input type="hidden" name="product_id" value="{{ $product->id }}">
                                <button type="submit"
                                        class="btn btn-danger"
                                        style="background-color: #dc3545; border-color: #dc3545;">
                                    <i class="lni lni-heart"></i> Wishlist
                                </button>
                            </form>
                        </div>

                    </div>
                </div>


                    </div>
                </div>
            </div>
        </div>

        {{-- Product Details --}}
        <div class="product-details-info mt-5">
            <div class="single-block">
                <h4>Details</h4>
                <p>{!! $product->description !!}</p>
            </div>

            {{-- Reviews --}}
            {{-- <div class="single-block mt-5">
                <h4 class="title">Latest Reviews</h4>
                @forelse($product->getReview as $review)
                    <div class="single-review">
                        <div class="review-info">
                            <h4>
                                {{ $review->subject ?? 'Review' }}
                                <span>{{ $review->user_info->name ?? 'Anonymous' }}</span>
                            </h4>
                            <p>{{ $review->review }}</p>
                        </div>
                    </div>
                @empty
                    <p>No reviews yet.</p>
                @endforelse
            </div> --}}
        </div>
    </div>
</section>
@endsection
