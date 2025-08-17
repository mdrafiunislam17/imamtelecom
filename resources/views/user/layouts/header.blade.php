 <div class="sidebar-dashboard">
                {{-- <div class="db-logo">
                    <a href="{{route('frontend.index')}}"><img src="{{ asset("uploads/" . $settings["SETTING_SITE_LOGO"]) }}" alt="Logo" style="background-color: wheat"><span>IMAM TELECOM</span></a>
                </div> --}}

                <div class="db-logo">
    <a href="{{ route('frontend.index') }}" target="_blank">
        <img src="{{ asset('uploads/' . $settings['SETTING_SITE_LOGO']) }}" alt="Logo" style="background-color: wheat">
        <span>IMAM TELECOM</span>
    </a>
</div>

                <div class="db-menu">
                    <ul>
                        <li class="{{ request()->routeIs('user') ? 'active' : '' }}">
                            <a href="{{route('user')}}">
                                <i class="icon-Vector-9"></i>
                                <span>Dashboard</span>
                            </a>
                        </li>
                        <li class="{{ request()->routeIs('user.order.index') ? 'active' : '' }}" >
                            <a href="{{route('user.order.index')}}">
                                 <i class="fas fa-hammer fa-chart-area"></i>
                                     <span>Orders</span>
                            </a>
                        </li>
                        {{-- <li>
                            {{route('user.order.index')}}
                            <a href="my-listing.html">
                                <i class="icon-Group-81"></i>
                                <span>My Listing</span>
                            </a>
                        </li>
                        <li>
                            <a href="add-tour.html">
                                <i class="icon-Group-91"></i>
                                <span>Add Tour</span>
                            </a>
                        </li>
                        <li>
                            <a href="my-favorite.html">
                                <i class="icon-Vector-10"></i>
                                <span>My Favorites</span>
                            </a>
                        </li> --}}
                        <li class="{{ request()->routeIs('editUser') ? 'active' : '' }}">
                            <a href="{{route('editUser')}}">
                                <i class="icon-profile-user-1"></i>
                                <span>My Profile</span>
                            </a>
                        </li>
                        <li>
                            <a href="{{route('login')}}">
                                <i class="icon-turn-off-1"></i>
                                <span>Logout</span>
                            </a>
                        </li>

                    </ul>


                </div>

            </div>
