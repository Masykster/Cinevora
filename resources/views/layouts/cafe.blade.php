<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="csrf-token" content="{{ csrf_token() }}">
    <title>@yield('title', 'Cafe Admin') - Cinevora Cafe</title>
    <link rel="icon" href="{{ asset('favicon.ico') }}">

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&family=Outfit:wght@400;500;600;700;800;900&display=swap" rel="stylesheet">

    @vite('resources/css/cafe.css')

</head>
<body>
    <header class="cafe-header">
        <div class="cafe-brand" style="display: flex; align-items: center; gap: 0.5rem;">
            <img src="{{ asset('images/cinevora-logo.webp') }}" alt="Cinevora Logo" width="55" height="55" style="height: 55px; object-fit: contain;">
            <small style="font-size: 0.7rem; color: var(--clr-text-muted); text-transform: uppercase; letter-spacing: 1.5px; font-weight: 700; margin-left: 0.25rem;">Cafe Admin</small>
        </div>
        <div style="display: flex; align-items: center; gap: 1rem;">
            <span class="text-sm">☕ {{ Auth::user()->name }}</span>
            <a href="{{ route('home') }}" class="btn btn-ghost btn-sm">🌐 Site</a>
            <form method="POST" action="{{ route('logout') }}" style="display:inline;">@csrf<button class="btn btn-ghost btn-sm">Logout</button></form>
        </div>
    </header>

    <div class="cafe-body">
        @if(session('success'))
            <div class="alert alert-success"><span>✓</span> {{ session('success') }}</div>
        @endif
        @if(session('error'))
            <div class="alert alert-error"><span>✕</span> {{ session('error') }}</div>
        @endif

        @yield('content')
    </div>
</body>
</html>
