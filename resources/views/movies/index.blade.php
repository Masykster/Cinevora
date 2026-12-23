@extends('layouts.app')
@section('title', 'Semua Film - Cinevora')

@section('content')
<div class="container section" style="max-width: 1024px;">
    
    <div style="display: flex; flex-direction: column; gap: 1.5rem; margin-bottom: 2.5rem;">
        <h1 class="font-heading" style="font-size: 2.5rem; font-weight: 700; text-transform: uppercase; color: #fff; letter-spacing: 0.5px;">Daftar Film</h1>
        
        {{-- FILTER PILLS (Horizontal Scroll on Mobile) --}}
        <div style="display: flex; gap: 0.75rem; overflow-x: auto; padding-bottom: 0.75rem; scrollbar-width: none; -ms-overflow-style: none; border-bottom: 2px solid var(--clr-border);">
            
            <a href="{{ route('movies.index') }}" class="pill {{ $status !== 'coming_soon' ? 'pill-active' : '' }}">
                Sedang Tayang
            </a>
            <a href="{{ route('movies.index', ['status' => 'coming_soon']) }}" class="pill {{ $status === 'coming_soon' ? 'pill-active' : '' }}">
                Akan Datang
            </a>
        </div>
    </div>

    {{-- SEARCH --}}
    <form action="{{ route('movies.index') }}" method="GET" style="margin-bottom: 3.5rem;">
        @if($status)
            <input type="hidden" name="status" value="{{ $status }}">
        @endif
        <div style="position: relative; max-width: 500px;">
            @svg('bx-search', 'bx', ['style' => 'position: absolute; left: 1.25rem; top: 50%; transform: translateY(-50%); color: var(--clr-text-muted); font-size: 1.3rem;'])
            <input type="text" name="search" value="{{ $search }}" class="form-input search-input" placeholder="CARI JUDUL FILM..." style="padding-left: 3.25rem; border-radius: var(--radius); background: var(--clr-surface-2); border-color: rgba(255,255,255,0.08); height: 48px; text-transform: uppercase; font-weight: 600; font-size: 0.85rem; letter-spacing: 0.5px;">
        </div>
    </form>

    {{-- MOVIE GRID --}}
    <div class="movie-grid">
        @forelse($movies as $movie)
            <div class="movie-card">
                <a href="{{ route('movies.show', $movie) }}" class="card-link">
                    <div class="movie-poster-wrapper">
                        @php
                            $posterResp = \App\Helpers\ImageHelper::getResponsiveAttributes($movie->poster_url, 'poster');
                        @endphp
                        <img src="{{ $posterResp['src'] }}" 
                             @if($posterResp['srcset']) srcset="{{ $posterResp['srcset'] }}" sizes="{{ $posterResp['sizes'] }}" @endif
                             alt="{{ $movie->title }}" class="movie-poster-img skeleton-img" loading="lazy">
                        
                        {{-- Hover overlay matching MyVue style --}}
                        <div class="movie-card-overlay" style="flex-direction: column; gap: 0.5rem;">
                            @if($movie->trailer_url)
                                <span data-open-url="{{ $movie->trailer_url }}" class="btn btn-outline btn-sm" style="font-weight: 700; font-size: 0.75rem; padding: 0.5rem 1.25rem; text-transform: uppercase; border-radius: 4px; display: inline-block; text-align: center; border-width: 2px; width: 130px; cursor: pointer; transition: var(--transition);">Lihat Trailer</span>
                            @endif
                            @if($movie->is_now_playing)
                                <span class="btn btn-primary btn-sm" style="font-weight: 700; font-size: 0.75rem; padding: 0.5rem 1.25rem; width: 130px; text-align: center; border-radius: 4px;">Beli Tiket</span>
                            @else
                                <span class="btn btn-primary btn-sm" style="font-weight: 700; font-size: 0.75rem; padding: 0.5rem 1.25rem; width: 130px; text-align: center; border-radius: 4px;">Info Detail</span>
                            @endif
                        </div>
                        
                        {{-- Top Badges --}}
                        <div style="position: absolute; top: 0.75rem; left: 0.75rem; display: flex; flex-direction: column; gap: 0.35rem; z-index: 5;">
                            <span class="badge-age-dark">{{ $movie->age_rating }}</span>
                            <span class="badge-format">2D</span>
                        </div>
                    </div>
                </a>
                
                <div style="padding: 0.75rem 0 0 0;">
                    <h3 class="font-heading movie-title-heading">
                        <a href="{{ route('movies.show', $movie) }}" style="color: inherit; text-decoration: none;">
                            {{ $movie->title }}
                        </a>
                    </h3>
                    <p style="font-size: 0.75rem; color: var(--clr-text-muted); font-weight: 600; text-transform: uppercase; letter-spacing: 0.5px;">{{ $movie->genre }}</p>
                    <div style="display: flex; align-items: center; gap: 0.25rem; margin-top: 0.35rem;">
                        @svg('bxs-star', 'bx', ['style' => 'color: var(--clr-primary); font-size: 0.9rem;'])
                        <span style="font-size: 0.8rem; font-weight: 700; color: #fff;">{{ number_format($movie->rating, 1) }}</span>
                    </div>
                </div>
            </div>
        @empty
            <div style="grid-column: 1 / -1; padding: 5rem 2rem; text-align: center; background: var(--clr-surface-2); border-radius: var(--radius); border: 1px dashed var(--clr-border);">
                @svg('bx-film', 'bx', ['style' => 'font-size: 4rem; color: var(--clr-primary); margin-bottom: 1.5rem; display: block; margin-inline: auto;'])
                <h3 class="font-heading font-bold" style="color: #fff; font-size: 1.4rem; text-transform: uppercase; letter-spacing: 0.5px;">Film tidak ditemukan</h3>
                <p class="text-muted text-sm mt-2" style="font-weight: 500;">Coba gunakan kata kunci pencarian lain.</p>
                @if($search)
                    <a href="{{ route('movies.index', array_filter(['status' => $status])) }}" class="btn btn-outline btn-sm mt-3" style="font-weight: 700;">Reset Pencarian</a>
                @endif
            </div>
        @endforelse
    </div>

    {{-- PAGINATION --}}
    @if($movies->hasPages())
        <div style="margin-top: 4rem; display: flex; justify-content: center;">
            {{ $movies->links('pagination::bootstrap-4') }}
        </div>
    @endif
</div>
@endsection

@push('styles')
    @vite('resources/css/pages/movies.css')
@endpush
