@extends('frontend.layouts.app')

@section('title', $blog->title)

@section('content')

<!-- Start Breadcrumbs -->
<div class="breadcrumbs">
    <div class="container">
        <div class="row align-items-center">
            <div class="col-lg-6 col-md-6 col-12">
                <div class="breadcrumbs-content">
                    {{-- <h1 class="page-title">{{ $blog->title }}</h1> --}}
                </div>
            </div>
            <div class="col-lg-6 col-md-6 col-12">
                <ul class="breadcrumb-nav">
                    <li><a href="{{ route('frontend.index') }}"><i class="lni lni-home"></i> Home</a></li>
                    <li><a href="#">Blog</a></li>
                    {{-- <li>{{ $blog->title }}</li> --}}
                </ul>
            </div>
        </div>
    </div>
</div>
<!-- End Breadcrumbs -->

<!-- Start Blog Single Area -->
<section class="section blog-single">
    <div class="container">
        <div class="row">
            <div class="col-lg-10 offset-lg-1 col-md-12 col-12">
                <div class="single-inner">
                    <div class="post-details">
                        <div class="post-thumbnails mb-4">
                            <img src="{{ asset('uploads/blog/' . $blog->image) }}" alt="{{ $blog->title }}" class="img-fluid" style="max-height:400px; object-fit:cover;">
                        </div>
                        <div class="meta-information mb-3">
                            <h2 class="post-title">{{ $blog->title }}</h2>
                            <ul class="meta-info list-inline">
                                <li class="list-inline-item"><i class="lni lni-user"></i> {{ $blog->posted_by ?? 'Admin' }}</li>
                                <li class="list-inline-item"><i class="lni lni-calendar"></i> {{ \Carbon\Carbon::parse($blog->posted_on)->format('d M Y') }}</li>
                                <li class="list-inline-item"><i class="lni lni-timer"></i> {{ $blog->read_time }} min read</li>
                            </ul>
                        </div>
                        <div class="detail-inner">
                            <p>{{ $blog->short_detail }}</p>
                            <div>{!! $blog->detail !!}</div>
                        </div>

                        <!-- Post Tags -->
                        <div class="post-tag mt-4">
                            @if($blog->tags)
                                @foreach(explode(',', $blog->tags) as $tag)
                                    <a href="{{ route('blogs.tag', trim($tag)) }}">#{{ trim($tag) }}</a>
                                @endforeach
                            @endif
                        </div>


                    </div>
                </div>
            </div>
        </div>
    </div>
</section>
<!-- End Blog Single Area -->

@endsection

@push('styles')
<style>
    .post-thumbnails img {
        width: 100%;
    }
    .meta-info li {
        margin-right: 15px;
        color: #555;
    }
    .post-tag a {
        margin-right: 10px;
        color: #007bff;
        text-decoration: none;
    }
    .post-tag a:hover {
        text-decoration: underline;
    }
</style>
@endpush

@push('scripts')
<script>
    // যদি JS প্রয়োজন হয় এখানে লিখতে পারো
</script>
@endpush
