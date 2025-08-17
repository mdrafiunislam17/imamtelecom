@extends('frontend.layouts.app')

@section('title', 'Blog')

@section('content')
<section class="blog-section section">
        <div class="container">
            <div class="row">
                <div class="col-12">
                    <div class="section-title">
                        <h2>Our  Blog</h2>
                        {{-- <p>There are many variations of passages of Lorem
                            Ipsum available, but the majority have suffered
                            alteration in some form.</p> --}}
                    </div>
                </div>
            </div>
            <div class="row">

                @foreach ($blogs as $blog)
                <div class="col-lg-4 col-md-6 col-12">
                    <!-- Start Single Blog -->
                    <div class="single-blog">
                        <div class="blog-img">
                            <a href="{{ route('blogDetails', ['title' => $blog->title]) }} ">
                                <img src="{{ asset("uploads/blog/$blog->image") }}" alt="#">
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

@endsection

@push('styles')
<style>

</style>
@endpush

@push('scripts')
<script>

</script>

@endpush
