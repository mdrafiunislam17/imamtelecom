<style>
    .search-form {
        display: flex;
        align-items: center;
    }

    .search-input input {
        padding: 8px 12px;
        border: 1px solid #ccc;
        border-right: none;
        outline: none;
    }

    .search-btn button {
        padding: 8px 12px;
        border: 1px solid #ccc;
        background: #f5f5f5;
        cursor: pointer;
    }

    .search-btn button i {
        font-size: 16px;
    }

    .search-btn button:hover {
        background: #ddd;
    }
    .navbar-cart .shopping-item {
    max-height: 500px;
    overflow-y: auto;
}

.cart-section,
.wishlist-section {
    padding: 15px;
    border-bottom: 1px solid #eee;
}

.dropdown-cart-header {
    display: flex;
    justify-content: space-between;
    margin-bottom: 10px;
}

.bottom {
    padding: 15px;
    background: #f9f9f9;
}

.actions {
    display: flex;
    gap: 10px;
    margin-top: 10px;
}

.btn-wishlist {
    background: #f5f5f5;
    color: #333;
}

.btn-checkout {
    background: #ff6b6b;
    color: white;
}
.lni {
    padding-top: 10px;
}

/* Mobile (iPhone 14 approx) */
@media (max-width: 430px) {
    /* Top-end (user login) fix */
.lni {
    padding-top: 10px;
}
}

</style>

<!-- Start Header Area -->
<header class="header navbar-area">
    <!-- Start Topbar -->
    <div class="topbar">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-lg-4 col-md-4 col-12">
                    <div class="top-left">
                        {{-- <ul class="menu-top-link">
                            <li>
                                <div class="select-position">
                                    <select id="select4">
                                        <option value="0" selected>$ USD</option>
                                        <option value="1">€ EURO</option>
                                        <option value="2">$ CAD</option>
                                        <option value="3">₹ INR</option>
                                        <option value="4">¥ CNY</option>
                                        <option value="5">৳ BDT</option>
                                    </select>
                                </div>
                            </li>
                            <li>
                                <div class="select-position">
                                    <select id="select5">
                                        <option value="0" selected>English</option>
                                        <option value="1">Español</option>
                                        <option value="2">Filipino</option>
                                        <option value="3">Français</option>
                                        <option value="4">العربية</option>
                                        <option value="5">हिन्दी</option>
                                        <option value="6">বাংলা</option>
                                    </select>
                                </div>
                            </li>
                        </ul> --}}
                    </div>
                </div>
                <div class="col-lg-4 col-md-4 col-12">
                    <div class="top-middle">
                        <ul class="useful-links">
                            <li><a href="{{ route('frontend.index') }}" style="color: wheat">Home</a></li>
                            <li><a href="{{ route('frontendAbout') }}">About Us</a></li>
                            <li><a href="{{ route('frontendContact') }}">Contact Us</a></li>
                        </ul>
                    </div>
                </div>
            <div class="col-lg-4 col-md-4 col-12">
            <div class="top-end">
                <div class="user">
                    <i class="lni lni-user"></i>
                    @auth
                        Hello, {{ Auth::user()->name }}
                    @else
                        Hello
                    @endauth
                </div>

                <ul class="user-login">
                    @auth
                        <li>
                            <form action="{{ route('logout') }}" method="POST">
                                @csrf
                                <button type="submit" class="btn btn-link p-0 m-0">Logout</button>
                            </form>
                        </li>
                    @else
                        <li><a href="{{ route('login') }}">Sign In</a></li>
                        <li><a href="{{ route('register') }}">Register</a></li>
                    @endauth
                </ul>
            </div>
        </div>

            </div>
        </div>
    </div>
    <!-- End Topbar -->

    <!-- Start Header Middle -->
    <div class="header-middle">
        <div class="container">
            <div class="row align-items-center">
                <!-- Logo -->
                <div class="col-lg-3 col-md-3 col-7">
                    <a class="navbar-brand" href="{{ route('frontend.index') }}">
                        <img src="{{ asset('uploads/' . $settings['SETTING_SITE_LOGO']) }}" alt="Logo">
                    </a>
                </div>

                <!-- Search Bar -->
                <div class="col-lg-5 col-md-7 d-xs-none">
                    <div class="main-menu-search">
                        <div class="navbar-search search-style-5">
                            <form action="{{ route('product.search') }}" method="get" class="search-form">
                                <div class="search-input">
                                    <input name="search" id="search" type="text" placeholder="Search">
                                </div>
                                <div class="search-btn">
                                    <button type="submit"><i class="lni lni-search-alt"></i></button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>

                <!-- Hotline, Wishlist, Cart -->
                <div class="col-lg-4 col-md-2 col-5">
                    <div class="middle-right-area">
                        <!-- Hotline -->
                        <div class="nav-hotline">
                            <i class="lni lni-phone" style="padding-top: 0px"></i>
                            <h3>Hotline: <span>{{ $settings['CONTACT_PHONE'] }}</span></h3>
                        </div>

                        <!-- Wishlist and Cart -->
                        <div class="navbar-cart">
                            <!-- Wishlist -->
                            <div class="wishlist">
                                @php
                                    $wishlistCount = auth()->check() ? \App\Models\Wishlist::where('user_id', auth()->id())
                                        ->whereNull('cart_id')
                                        ->sum('quantity') : 0;
                                @endphp
                                <a href="{{ route('cart') }}">
                                    <i class="lni lni-heart"></i>
                                    <span class="total-items">{{ $wishlistCount }}</span>
                                </a>

                                @auth
                                    {{-- <div class="shopping-item">
                                        <div class="dropdown-cart-header">
                                            <span>{{ $wishlistItems->count() }} Items</span>
                                            <a href="{{ route('wishlist') }}">View Wishlist</a>
                                        </div>
                                        <ul class="shopping-list">
                                            @foreach($wishlistItems as $item)
                                                @php $photo = explode(',', $item->product->photo); @endphp
                                                <li>
                                                    <a href="{{ route('wishlist-delete', $item->id) }}" class="remove" title="Remove this item">
                                                        <i class="fa fa-remove"></i>
                                                    </a>
                                                    <a class="cart-img" href="{{ route('product-detail', $item->product->slug) }}">
                                                        <img src="{{ $photo[0] }}" alt="{{ $item->product->title }}">
                                                    </a>
                                                    <h4>
                                                        <a href="{{ route('product-detail', $item->product->slug) }}" target="_blank">
                                                            {{ $item->product->title }}
                                                        </a>
                                                    </h4>
                                                    <p class="quantity">{{ $item->quantity }} x - <span class="amount">${{ number_format($item->price, 2) }}</span></p>
                                                </li>
                                            @endforeach
                                        </ul>
                                        <div class="bottom">
                                            <div class="total">
                                                <span>Total</span>
                                                <span class="total-amount">${{ number_format($totalPrice, 2) }}</span>
                                            </div>
                                            <a href="{{ route('cart') }}" class="btn animate">Cart</a>
                                        </div>
                                    </div> --}}
                                @endauth
                            </div>

                            <!-- Cart -->
                            <div class="cart-items">
                                @php
                                    $cartCount = Auth::check() ? \App\Models\Cart::where('user_id', auth()->id())
                                        ->whereNull('order_id')
                                        ->sum('quantity') : 0;
                                @endphp
                                <a href="{{ route('cart') }}" class="main-btn">
                                    <i class="lni lni-cart"></i>
                                    <span class="total-items">{{ $cartCount }}</span>
                                </a>

                                @auth
                                    @php
                                        $cartItems = \App\Models\Cart::with('product')
                                            ->where('user_id', auth()->id())
                                            ->whereNull('order_id')
                                            ->get();
                                        $totalAmount = $cartItems->sum('amount');
                                    @endphp

                                    <div class="shopping-item">
                                        <div class="dropdown-cart-header">
                                            <span>{{ $cartItems->count() }} Items</span>
                                            <a href="{{ route('cart') }}">View Cart</a>
                                        </div>
                                        <ul class="shopping-list">
                                            @foreach($cartItems as $data)
                                                @php $photo = explode(',', $data->product['photo']); @endphp
                                                <li>
                                                    <a href="{{ route('cart-delete', $data->id) }}" class="remove" title="Remove this item">
                                                        <i class="lni lni-close"></i>
                                                    </a>
                                                  <a class="cart-img" href="{{ route('product-detail', $data->product->slug) }}">
                                                    <img src="{{ asset('uploads/product/' . $data->product->photo) }}" alt="{{ $data->product->title }}">
                                                </a>

                                                    <div class="content">
                                                        <h4>
                                                            <a href="{{ route('product-detail', $data->product['slug']) }}">
                                                                {{ $data->product['title'] }}
                                                            </a>
                                                        </h4>
                                                        <p class="quantity">{{ $data->quantity }} x - <span class="amount">${{ number_format($data->price, 2) }}</span></p>
                                                    </div>
                                                </li>
                                            @endforeach
                                        </ul>
                                        <div class="bottom">
                                            <div class="total">
                                                <span>Total</span>
                                                <span class="total-amount">${{ number_format($totalAmount, 2) }}</span>
                                            </div>
                                            <div class="button">
                                                <a href="{{ route('checkout') }}" class="btn animate">Checkout</a>
                                            </div>
                                        </div>
                                    </div>
                                @endauth
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- End Header Middle -->

    <!-- Start Header Bottom -->
    <div class="container">
        <div class="row align-items-center">
            <div class="col-lg-8 col-md-6 col-12">
                <div class="nav-inner">
                    <!-- Start Mega Category Menu -->
                    <div class="mega-category-menu">
                        <span class="cat-button"><i class="lni lni-menu"></i>All Categories</span>
                        <ul class="sub-category">
                            @foreach ($categories as $categorie)
                                 <li><a href="{{ route('category.products',$categorie->slug) }}">{{ $categorie->title }}</a></li>
                            @endforeach

                        </ul>
                    </div>
                    <!-- End Mega Category Menu -->

                    <!-- Start Navbar -->
                    <nav class="navbar navbar-expand-lg">
                        <button class="navbar-toggler mobile-menu-btn" type="button" data-bs-toggle="collapse"
                            data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent"
                            aria-expanded="false" aria-label="Toggle navigation">
                            <span class="toggler-icon"></span>
                            <span class="toggler-icon"></span>
                            <span class="toggler-icon"></span>
                        </button>
                        <div class="collapse navbar-collapse sub-menu-bar" id="navbarSupportedContent">
                            <ul id="nav" class="navbar-nav ms-auto">
                                <li class="nav-item">
                                    <a href="{{ route('frontend.index') }}" aria-label="Toggle navigation">Home</a>
                                </li>
                                 <li class="nav-item">
                                    <a href="{{ route('frontendAbout') }}" aria-label="Toggle navigation">About</a>
                                </li>
                                {{-- <li class="nav-item">
                                    <a class="dd-menu collapsed" href="javascript:void(0)" data-bs-toggle="collapse"
                                        data-bs-target="#submenu-1-2" aria-controls="navbarSupportedContent"
                                        aria-expanded="false" aria-label="Toggle navigation">Pages</a>
                                    <ul class="sub-menu collapse" id="submenu-1-2">
                                        <li class="nav-item"><a href="about-us.html">About Us</a></li>
                                        <li class="nav-item"><a href="faq.html">Faq</a></li>
                                        <li class="nav-item"><a href="login.html">Login</a></li>
                                        <li class="nav-item"><a href="register.html">Register</a></li>
                                        <li class="nav-item"><a href="mail-success.html">Mail Success</a></li>
                                        <li class="nav-item"><a href="404.html">404 Error</a></li>
                                    </ul>
                                </li> --}}
                                <li class="nav-item">
                                    <a class="dd-menu active collapsed" href="javascript:void(0)"
                                        data-bs-toggle="collapse" data-bs-target="#submenu-1-3"
                                        aria-controls="navbarSupportedContent" aria-expanded="false"
                                        aria-label="Toggle navigation">Shop</a>
                                    <ul class="sub-menu collapse" id="submenu-1-3">
                                        {{-- <li class="nav-item"><a href="product-grids.html">Shop Grid</a></li>
                                        <li class="nav-item"><a href="product-list.html">Shop List</a></li>
                                        <li class="nav-item"><a href="product-details.html">shop Single</a></li> --}}
                                        <li class="nav-item "><a href="{{ route('cart') }}">Cart</a></li>
                                        <li class="nav-item"><a href="{{ route('checkout') }}">Checkout</a></li>
                                        {{-- <li class="nav-item"><a href="{{ route('wishlist') }}">Wishlist</a></li> --}}
                                    </ul>
                                </li>
                                <li class="nav-item">
                                    <a href="{{ route('frontendBlog') }}" aria-label="Toggle navigation">Blog </a>
                                </li>
                                <li class="nav-item">
                                    <a href="{{ route('frontendContact') }}" aria-label="Toggle navigation">Contact Us</a>
                                </li>
                            </ul>
                        </div>
                    </nav>
                    <!-- End Navbar -->
                </div>
            </div>
            <div class="col-lg-4 col-md-6 col-12">
                <!-- Start Nav Social -->
                <div class="nav-social">
                    <h5 class="title">Follow Us:</h5>
                    <ul>
                        <li><a href="{{ $settings["SETTING_SOCIAL_FACEBOOK"] }}"><i class="lni lni-facebook-filled"></i></a></li>
                        <li><a href="{{ $settings["SETTING_SOCIAL_TWITTER"] }}"><i class="lni lni-twitter-original"></i></a></li>
                        <li><a href="{{ $settings["SETTING_SOCIAL_INSTAGRAM"] }}"><i class="lni lni-instagram"></i></a></li>
                        {{-- <li><a href="javascript:void(0)"><i class="lni lni-skype"></i></a></li> --}}
                    </ul>
                </div>
                <!-- End Nav Social -->
            </div>
        </div>
    </div>
    <!-- End Header Bottom -->
</header>
<!-- End Header Area -->
