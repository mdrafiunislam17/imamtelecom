@extends('frontend.layouts.app')

@section('title', 'Home Page')


    <style>
.single-slider::after {
    content: "";
    position: absolute;
    top: 0; left: 0;
    width: 100%; height: 100%;
    background: rgba(0,0,0,0.4);
}

.single-slider .content {
    position: relative;
    z-index: 2;
}

.single-slider h2 {
    font-size: 2.5rem;
}

.single-slider h5 {
    font-size: 1.2rem;
}

.single-slider h2, .single-slider h5 {
    color: #fff;
}

@media (max-width: 768px) {
    .single-slider h2 {
        font-size: 1.8rem;
    }
    .single-slider h5 {
        font-size: 1rem;
    }
}
</style>


@section('content')

<section class="hero-area">
    <div id="heroCarousel" class="carousel slide" data-bs-ride="carousel">
        <div class="carousel-inner">
            @foreach($sliders as $key => $slider)
                <div class="carousel-item @if($key == 0) active @endif">
                    <div class="single-slider d-flex align-items-center justify-content-center"
                         style="background-image: url('{{ asset("uploads/slider/$slider->image") }}'); height: 80vh; background-size: cover; background-position: center;">
                        <div class="content text-center text-white">
                            @if($slider->subtitle)
                                <h5 class="mb-2">{{ $slider->subtitle }}</h5>
                            @endif
                            <h2>{{ $slider->title }}</h2>
                        </div>
                    </div>
                </div>
            @endforeach
        </div>

        <!-- Carousel controls -->
        <button class="carousel-control-prev" type="button" data-bs-target="#heroCarousel" data-bs-slide="prev">
            <span class="carousel-control-prev-icon"></span>
            <span class="visually-hidden">Previous</span>
        </button>
        <button class="carousel-control-next" type="button" data-bs-target="#heroCarousel" data-bs-slide="next">
            <span class="carousel-control-next-icon"></span>
            <span class="visually-hidden">Next</span>
        </button>

        <!-- Carousel indicators -->
        <div class="carousel-indicators">
            @foreach($sliders as $key => $slider)
                <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="{{ $key }}" class="@if($key == 0) active @endif" aria-current="true" aria-label="Slide {{ $key+1 }}"></button>
            @endforeach
        </div>
    </div>
</section>




      <section class="shipping-info">
        <div class="container" >
            <ul>
                <!-- Free Shipping -->
                <li>
                    <div class="media-icon">
                        <i class="lni lni-delivery"></i>
                    </div>
                    <div class="media-body">
                        <h5>Free Shipping</h5>
                        {{-- <span>On order over $99</span> --}}
                    </div>
                </li>
                <!-- Money Return -->
                <li>
                    <div class="media-icon">
                        <i class="lni lni-support"></i>
                    </div>
                    <div class="media-body">
                        <h5>24/7 Support.</h5>
                        {{-- <span>Live Chat Or Call.</span> --}}
                    </div>
                </li>
                <!-- Support 24/7 -->
                {{-- <li>
                    <div class="media-icon">
                        <i class="lni lni-credit-cards"></i>
                    </div>
                    <div class="media-body">
                        <h5>Online Payment.</h5>
                        <span>Secure Payment Services.</span>
                    </div>
                </li> --}}
                <!-- Safe Payment -->
                <li>
                    <div class="media-icon">
                        <i class="lni lni-reload"></i>
                    </div>
                    <div class="media-body">
                        <h5>Easy Return.</h5>
                        {{-- <span>Hassle Free Shopping.</span> --}}
                    </div>
                </li>
            </ul>
        </div>
    </section>

    <!-- Start Featured Categories Area -->
    {{-- <section class="featured-categories section">
        <div class="container">
            <div class="row">
                <div class="col-12">
                    <div class="section-title">
                        <h2>Featured Categories</h2>
                        <p>There are many variations of passages of Lorem Ipsum available, but the majority have
                            suffered alteration in some form.</p>
                    </div>
                </div>
            </div>
            <div class="row">
                <div class="col-lg-4 col-md-6 col-12">
                    <!-- Start Single Category -->
                    <div class="single-category">
                        <h3 class="heading">TV & Audios</h3>
                        <ul>
                            <li><a href="product-grids.html">Smart Television</a></li>
                            <li><a href="product-grids.html">QLED TV</a></li>
                            <li><a href="product-grids.html">Audios</a></li>
                            <li><a href="product-grids.html">Headphones</a></li>
                            <li><a href="product-grids.html">View All</a></li>
                        </ul>
                        <div class="images">
                            <img src="assets/images/featured-categories/fetured-item-1.png" alt="#">
                        </div>
                    </div>
                    <!-- End Single Category -->
                </div>
                <div class="col-lg-4 col-md-6 col-12">
                    <!-- Start Single Category -->
                    <div class="single-category">
                        <h3 class="heading">Desktop & Laptop</h3>
                        <ul>
                            <li><a href="product-grids.html">Smart Television</a></li>
                            <li><a href="product-grids.html">QLED TV</a></li>
                            <li><a href="product-grids.html">Audios</a></li>
                            <li><a href="product-grids.html">Headphones</a></li>
                            <li><a href="product-grids.html">View All</a></li>
                        </ul>
                        <div class="images">
                            <img src="assets/images/featured-categories/fetured-item-2.png" alt="#">
                        </div>
                    </div>
                    <!-- End Single Category -->
                </div>
                <div class="col-lg-4 col-md-6 col-12">
                    <!-- Start Single Category -->
                    <div class="single-category">
                        <h3 class="heading">Cctv Camera</h3>
                        <ul>
                            <li><a href="product-grids.html">Smart Television</a></li>
                            <li><a href="product-grids.html">QLED TV</a></li>
                            <li><a href="product-grids.html">Audios</a></li>
                            <li><a href="product-grids.html">Headphones</a></li>
                            <li><a href="product-grids.html">View All</a></li>
                        </ul>
                        <div class="images">
                            <img src="assets/images/featured-categories/fetured-item-3.png" alt="#">
                        </div>
                    </div>
                    <!-- End Single Category -->
                </div>
                <div class="col-lg-4 col-md-6 col-12">
                    <!-- Start Single Category -->
                    <div class="single-category">
                        <h3 class="heading">Dslr Camera</h3>
                        <ul>
                            <li><a href="product-grids.html">Smart Television</a></li>
                            <li><a href="product-grids.html">QLED TV</a></li>
                            <li><a href="product-grids.html">Audios</a></li>
                            <li><a href="product-grids.html">Headphones</a></li>
                            <li><a href="product-grids.html">View All</a></li>
                        </ul>
                        <div class="images">
                            <img src="assets/images/featured-categories/fetured-item-4.png" alt="#">
                        </div>
                    </div>
                    <!-- End Single Category -->
                </div>
                <div class="col-lg-4 col-md-6 col-12">
                    <!-- Start Single Category -->
                    <div class="single-category">
                        <h3 class="heading">Smart Phones</h3>
                        <ul>
                            <li><a href="product-grids.html">Smart Television</a></li>
                            <li><a href="product-grids.html">QLED TV</a></li>
                            <li><a href="product-grids.html">Audios</a></li>
                            <li><a href="product-grids.html">Headphones</a></li>
                            <li><a href="product-grids.html">View All</a></li>
                        </ul>
                        <div class="images">
                            <img src="assets/images/featured-categories/fetured-item-5.png" alt="#">
                        </div>
                    </div>
                    <!-- End Single Category -->
                </div>
                <div class="col-lg-4 col-md-6 col-12">
                    <!-- Start Single Category -->
                    <div class="single-category">
                        <h3 class="heading">Game Console</h3>
                        <ul>
                            <li><a href="product-grids.html">Smart Television</a></li>
                            <li><a href="product-grids.html">QLED TV</a></li>
                            <li><a href="product-grids.html">Audios</a></li>
                            <li><a href="product-grids.html">Headphones</a></li>
                            <li><a href="product-grids.html">View All</a></li>
                        </ul>
                        <div class="images">
                            <img src="assets/images/featured-categories/fetured-item-6.png" alt="#">
                        </div>
                    </div>
                    <!-- End Single Category -->
                </div>
            </div>
        </div>
    </section> --}}
    <!-- End Features Area -->

    <!-- Start Trending Product Area -->
    <section class="trending-product section">
        <div class="container">
            <div class="row">
                <div class="col-12">
                    <div class="section-title">
                        <h2>Trending Product</h2>
                    </div>
                </div>
            </div>
            <div class="row">
                @foreach ($products->filter(fn($product) => $product->condition == 'new' || $product->condition == 'hot') as $product)

                   <div class="col-lg-3 col-md-6 col-12">
                    <!-- Start Single Product -->
                    <div class="single-product">
                        <div class="product-image">
                            <img src="{{  asset('uploads/product/' . $product->photo) }}" alt="#" style="height: 200px; object-fit: cover; width: 100%;">
                            {{-- <span class="new-tag">Hot</span> --}}

                                 @if($product->condition == 'new')
                                    <span class="new-tag">New</span>
                                @elseif($product->condition == 'hot')
                                     <span class="new-tag bg-danger">Hot</span>
                                @endif

                            <div class="button">
                                <a href="{{ route('product-detail',$product->slug) }}" class="btn"><i class="lni lni-cart"></i> Add to Cart</a>
                            </div>
                        </div>
                        <div class="product-info">
                            <span class="category">{{ $product->title }}</span>
                            <h4 class="title">
                                <a href="{{ route('product-detail',$product->slug) }}">
                               {{ optional($product->brand)->title }}

                                </a>
                            </h4>
                            <div class="price">
                                <span>৳ {{ $product->price }}</span>
                            </div>
                        </div>
                    </div>
                    <!-- End Single Product -->
                </div>

                  @endforeach



                    <!-- End Single Product -->
                </div>
            </div>
        </div>
    </section>
    <!-- End Trending Product Area -->


      <section class="trending-product section">
        <div class="container">
            <div class="row">
                <div class="col-12">
                    <div class="section-title">
                        <h2>All Product</h2>
                    </div>
                </div>
            </div>
            <div class="row">
            @foreach ($products as $product)
                   <div class="col-lg-3 col-md-6 col-12">
                    <!-- Start Single Product -->
                    <div class="single-product">
                        <div class="product-image">
                            <img src="{{  asset('uploads/product/' . $product->photo) }}" alt="#" style="height: 200px; object-fit: cover; width: 100%;">

                            <div class="button">
                                <a href="{{ route('product-detail',$product->slug) }}" class="btn"><i class="lni lni-cart"></i> Add to Cart</a>
                            </div>
                        </div>
                        <div class="product-info">
                            <span class="category">{{ $product->title }}</span>
                            <h4 class="title">
                                <a href="{{ route('product-detail',$product->slug) }}">
                               {{ optional($product->brand)->title }}

                                </a>
                            </h4>
                            <div class="price">
                                <span>৳ {{ $product->price }}</span>
                            </div>
                        </div>
                    </div>
                    <!-- End Single Product -->
                </div>

                  @endforeach



                    <!-- End Single Product -->
                </div>
            </div>
        </div>
    </section>



    <!-- Start Home Product List -->
   <section class="home-product-list section">
    <div class="container">
        <div class="row">
            <!-- Best Sellers -->
            <div class="col-lg-4 col-md-4 col-12 custom-responsive-margin">
                <h4 class="list-title">Best Sellers</h4>
                @foreach ($products->where('category', 'best_seller') as $product)
                <div class="single-list">
                    <div class="list-image">
                        <a href="{{ route('product-detail', $product->slug) }}">
                            <img src="{{ asset('uploads/product/' . $product->photo) }}" alt="{{ $product->title }}">
                        </a>
                    </div>
                    <div class="list-info">
                        <h3>
                            <a href="{{ route('product-detail', $product->slug) }}">{{ $product->title }}</a>
                        </h3>
                        <span>৳ {{ $product->price }}</span>
                    </div>
                </div>
                @endforeach
            </div>

            <!-- New Arrivals -->
            <div class="col-lg-4 col-md-4 col-12 custom-responsive-margin">
                <h4 class="list-title">New Arrivals</h4>
                @foreach ($products->where('condition', 'new') as $product)
                <div class="single-list">
                    <div class="list-image">
                        <a href="{{ route('product-detail', $product->slug) }}">
                            <img src="{{ asset('uploads/product/' . $product->photo) }}" alt="{{ $product->title }}">
                        </a>
                    </div>
                    <div class="list-info">
                        <h3>
                            <a href="{{ route('product-detail', $product->slug) }}">{{ $product->title }}</a>
                        </h3>
                        <span>৳ {{ $product->price }}</span>
                    </div>
                </div>
                @endforeach
            </div>

            <!-- Top Rated -->
            <div class="col-lg-4 col-md-4 col-12">
                <h4 class="list-title">Top Rated</h4>
                @foreach ($products->where('rating', '>=', 4) as $product)
                <div class="single-list">
                    <div class="list-image">
                        <a href="{{ route('product-detail', $product->slug) }}">
                            <img src="{{ asset('uploads/product/' . $product->photo) }}" alt="{{ $product->title }}">
                        </a>
                    </div>
                    <div class="list-info">
                        <h3>
                            <a href="{{ route('product-detail', $product->slug) }}">{{ $product->title }}</a>
                        </h3>
                        <span>৳ {{ $product->price }}</span>
                    </div>
                </div>
                @endforeach
            </div>
        </div>
    </div>
</section>

    <!-- End Home Product List -->

    <!-- Start Brands Area -->
    {{-- <div class="brands">
        <div class="container">
            <div class="row">
                <div class="col-lg-6 offset-lg-3 col-md-12 col-12">
                    <h2 class="title">Popular Brands</h2>
                </div>
            </div>
            <div class="brands-logo-wrapper">
                <div class="brands-logo-carousel d-flex align-items-center justify-content-between">
                    <div class="brand-logo">
                        <img src="assets/images/brands/01.png" alt="#">
                    </div>
                    <div class="brand-logo">
                        <img src="assets/images/brands/02.png" alt="#">
                    </div>
                    <div class="brand-logo">
                        <img src="assets/images/brands/03.png" alt="#">
                    </div>
                    <div class="brand-logo">
                        <img src="assets/images/brands/04.png" alt="#">
                    </div>
                    <div class="brand-logo">
                        <img src="assets/images/brands/05.png" alt="#">
                    </div>
                    <div class="brand-logo">
                        <img src="assets/images/brands/06.png" alt="#">
                    </div>
                    <div class="brand-logo">
                        <img src="assets/images/brands/03.png" alt="#">
                    </div>
                    <div class="brand-logo">
                        <img src="assets/images/brands/04.png" alt="#">
                    </div>
                </div>
            </div>
        </div>
    </div> --}}
    <!-- End Brands Area -->

    <!-- Start Blog Section Area -->
    <section class="blog-section section">
        <div class="container">
            <div class="row">
                <div class="col-12">
                    <div class="section-title">
                        <h2>Our Latest Blog</h2>
                        {{-- <p>There are many variations of passages of Lorem
                            Ipsum available, but the majority have suffered
                            alteration in some form.</p> --}}
                    </div>
                </div>
            </div>
            <div class="row">

                @foreach ($latestBlogs as $blog)
                <div class="col-lg-4 col-md-6 col-12">
                    <!-- Start Single Blog -->
                    <div class="single-blog">
                        <div class="blog-img">
                            <a href="{{ route('blogDetails', ['title' => $blog->title]) }} ">
                                <img src="{{ asset("uploads/blog/$blog->image") }}" alt="#" height="50%" >
                            </a>
                        </div>
                        <div class="blog-content">
                            {{-- <a class="category" href="javascript:void(0)">{{$blog->title }}</a> --}}
                            <h4>
                                <a href="{{ route('blogDetails', ['title' => $blog->title]) }} ">{{$blog->title }}</a>
                            </h4>
                            <p>{{ \Illuminate\Support\Str::words($blog->short_detail, 23, '.........') }}</p>

                            <div class="button">
                                <a href="{{ route('blogDetails', ['title' => $blog->title]) }} " class="btn">Read More</a>
                            </div>
                        </div>
                    </div>
                    <!-- End Single Blog -->
                </div>

                @endforeach

            </div>
        </div>
    </section>
    <!-- End Blog Section Area -->

    <!-- Start Shipping Info -->

    <!-- End Shipping Info -->
@endsection
