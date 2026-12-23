<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="csrf-token" content="{{ csrf_token() }}">
    <meta name="description" content="@yield('meta_description', 'Cinevora - Booking Cinema & Cafe')">

    <title>@yield('title', 'Cinevora')</title>
    <link rel="icon" href="{{ asset('favicon.ico') }}">

    <link rel="preconnect" href="https://image.tmdb.org">
    @foreach (['oswald', 'plus-jakarta-sans'] as $font)
        <link rel="preload" as="font" type="font/woff2" crossorigin href="{{ Vite::asset("node_modules/@fontsource-variable/{$font}/files/{$font}-latin-wght-normal.woff2") }}">
    @endforeach
    @vite(['resources/css/app.css', 'resources/js/app.js'])

    @stack('styles')
</head>
<body>
    {{-- TOP NAVBAR --}}
    <nav class="navbar" id="navbar">
        <a href="{{ route('home') }}" class="navbar-brand">
            <img src="{{ asset('images/cinevora-logo.webp') }}" alt="Cinevora Logo" width="64" height="64" style="height: 64px; object-fit: contain;">
        </a>

        {{-- Desktop Menu --}}
        <div class="desktop-nav">
            <div class="location-pill">
                @svg('bx-map', 'bx')
                <span>{{ request()->cookie('cinevora_city', 'Semua Kota') }}</span>
                @svg('bx-chevron-down', 'bx pill-chevron')
                <div class="city-dropdown">
                    <div class="city-dropdown-item {{ !request()->cookie('cinevora_city') ? 'active' : '' }}" data-city="">
                        @svg('bx-check', 'bx check-icon') Semua Kota
                    </div>
                    @foreach($navCities as $city)
                    <div class="city-dropdown-item {{ request()->cookie('cinevora_city') === $city ? 'active' : '' }}" data-city="{{ $city }}">
                        @svg('bx-check', 'bx check-icon') {{ $city }}
                    </div>
                    @endforeach
                </div>
            </div>
            <div style="width: 1px; height: 20px; background: var(--clr-border); margin: 0 0.5rem;"></div>
            <a href="{{ route('cinemas.index') }}" class="nav-link {{ request()->routeIs('cinemas.*') ? 'active' : '' }}">Bioskop</a>
            <a href="{{ route('movies.index') }}" class="nav-link {{ request()->routeIs('movies.*') ? 'active' : '' }}">Film</a>
            <a href="{{ route('cafe.menu') }}" class="nav-link {{ request()->routeIs('cafe.menu') ? 'active' : '' }}">Cafe</a>
            
            <div style="width: 1px; height: 20px; background: var(--clr-border); margin: 0 0.5rem;"></div>
            
            @auth
                <a href="{{ route('profile.index') }}" class="nav-link" style="display:flex; align-items:center; gap:0.5rem;">
                    <div style="width:28px;height:28px;border-radius:50%;background:var(--clr-primary);color:white;display:flex;align-items:center;justify-content:center;font-size:0.75rem;font-weight:bold;">
                        {{ strtoupper(substr(Auth::user()->name, 0, 1)) }}
                    </div>
                    {{ Auth::user()->name }}
                </a>
            @else
                <a href="{{ route('login') }}" class="nav-link">Login</a>
                <a href="{{ route('register') }}" class="btn btn-primary btn-sm">Buat akun</a>
            @endauth
        </div>

        {{-- Mobile Top Right --}}
        <div class="desktop-nav" id="mobileTopRight">
             <div class="location-pill" style="font-size: 0.7rem; padding: 0.3rem 0.6rem;">
                @svg('bx-map', 'bx')
                <span>{{ request()->cookie('cinevora_city', 'Semua Kota') }}</span>
                @svg('bx-chevron-down', 'bx pill-chevron')
                <div class="city-dropdown">
                    <div class="city-dropdown-item {{ !request()->cookie('cinevora_city') ? 'active' : '' }}" data-city="">
                        @svg('bx-check', 'bx check-icon') Semua Kota
                    </div>
                    @foreach($navCities as $city)
                    <div class="city-dropdown-item {{ request()->cookie('cinevora_city') === $city ? 'active' : '' }}" data-city="{{ $city }}">
                        @svg('bx-check', 'bx check-icon') {{ $city }}
                    </div>
                    @endforeach
                </div>
            </div>
        </div>
    </nav>

    {{-- FLASH MESSAGES --}}
    <main>
    <div class="main-content">
        <div class="container">
            @if(session('success'))
                <div class="alert alert-success" style="margin-top: 1rem;">
                    @svg('bx-check-circle', 'bx') <span>{{ session('success') }}</span>
                </div>
            @endif
            @if(session('error'))
                <div class="alert alert-error" style="margin-top: 1rem;">
                    @svg('bx-x-circle', 'bx') <span>{{ session('error') }}</span>
                </div>
            @endif
        </div>

        @yield('content')
    </div>
    </main>

    {{-- MOBILE BOTTOM NAV --}}
    <nav class="bottom-nav">
        <a href="{{ route('home') }}" class="bottom-nav-item {{ request()->routeIs('home') ? 'active' : '' }}">
            @svg(request()->routeIs('home') ? 'bxs-home' : 'bx-home', 'bx')
            <span>Beranda</span>
        </a>
        <a href="{{ route('cinemas.index') }}" class="bottom-nav-item {{ request()->routeIs('cinemas.*') ? 'active' : '' }}">
            @svg(request()->routeIs('cinemas.*') ? 'bxs-building' : 'bx-building', 'bx')
            <span>Bioskop</span>
        </a>
        <a href="{{ route('movies.index') }}" class="bottom-nav-item {{ request()->routeIs('movies.*') ? 'active' : '' }}">
            @svg(request()->routeIs('movies.*') ? 'bxs-film' : 'bx-film', 'bx')
            <span>Film</span>
        </a>
        <a href="{{ route('cafe.menu') }}" class="bottom-nav-item {{ request()->routeIs('cafe.menu') ? 'active' : '' }}">
            @svg(request()->routeIs('cafe.menu') ? 'bxs-coffee-togo' : 'bx-coffee-togo', 'bx')
            <span>civore</span>
        </a>
        <a href="{{ route(Auth::check() ? 'profile.index' : 'login') }}" class="bottom-nav-item {{ request()->routeIs('profile.*') || request()->routeIs('login') ? 'active' : '' }}">
            @svg((request()->routeIs('profile.*') || request()->routeIs('login')) ? 'bxs-user' : 'bx-user', 'bx')
            <span>Akun</span>
        </a>
    </nav>

    {{-- DESKTOP FOOTER --}}
    <footer class="footer">
        <div class="footer-content">
            <div>
                <div style="margin-bottom: 0.5rem;">
                    <img src="{{ asset('images/cinevora-logo.webp') }}" alt="Cinevora Logo" width="64" height="64" style="height: 64px; object-fit: contain;">
                </div>
                <p class="text-muted text-sm mt-1">Sistem Booking Cinema & Cafe</p>
                <p class="text-xs text-muted mt-2">© {{ date('Y') }} Cinevora. All rights reserved.</p>
            </div>
            <div style="display:flex; gap: 3rem;">
                <div>
                    <h4 class="font-bold mb-2" style="font-size: 0.95rem; color: #fff;">Menu</h4>
                    <ul style="list-style:none; padding:0; display:flex; flex-direction:column; gap:0.50rem; font-size:0.85rem;">
                        <li><a href="{{ route('home') }}" class="footer-link">Bioskop</a></li>
                        <li><a href="{{ route('movies.index') }}" class="footer-link">Film</a></li>
                        <li><a href="{{ route('cafe.menu') }}" class="footer-link">Cafe Box</a></li>
                    </ul>
                </div>
            </div>
        </div>
    </footer>

    @stack('scripts')
</body>
</html>
