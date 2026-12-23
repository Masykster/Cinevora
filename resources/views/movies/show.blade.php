@extends('layouts.app')
@section('title', $movie->title)
@section('meta_description', Str::limit($movie->synopsis, 160))

@section('content')
{{-- MOVIE DETAIL HEADER WITH BACKDROP --}}
<div style="position: relative; padding: 5rem 0 2.5rem 0; overflow: hidden; display: flex; align-items: flex-end; border-bottom: 1px solid var(--clr-border);">
    @php
        $bannerResp = \App\Helpers\ImageHelper::getResponsiveAttributes($movie->banner_url, 'banner');
    @endphp
    <img src="{{ $bannerResp['src'] }}" 
         @if($bannerResp['srcset']) srcset="{{ $bannerResp['srcset'] }}" sizes="{{ $bannerResp['sizes'] }}" @endif
         alt="{{ $movie->title }}" 
         style="position: absolute; inset: 0; width: 100%; height: 100%; object-fit: cover; z-index: 1;"
         fetchpriority="high">
    {{-- High contrast gradients blending into absolute black --}}
    <div style="position: absolute; inset: 0; background: linear-gradient(to bottom, rgba(0,0,0,0.1), rgba(0,0,0,1) 98%); z-index: 2;"></div>
    <div style="position: absolute; inset: 0; background: linear-gradient(to right, rgba(0,0,0,0.95), rgba(0,0,0,0.5) 50%, transparent 100%); z-index: 2;"></div>
    
    <div class="container" style="position: relative; z-index: 10; display: flex; gap: 2.5rem; align-items: flex-end; flex-wrap: wrap; width: 100%;">
        {{-- POSTER --}}
        <div style="width: 160px; flex-shrink: 0; box-shadow: 0 15px 35px rgba(0,0,0,0.95);">
            <div style="border-radius: var(--radius); overflow: hidden; border: 1px solid rgba(255,255,255,0.08);">
                @php
                    $posterResp = \App\Helpers\ImageHelper::getResponsiveAttributes($movie->poster_url, 'poster');
                @endphp
                <img src="{{ $posterResp['src'] }}" 
                     @if($posterResp['srcset']) srcset="{{ $posterResp['srcset'] }}" sizes="{{ $posterResp['sizes'] }}" @endif
                     alt="{{ $movie->title }}" class="skeleton-img" style="width: 100%; display: block;">
            </div>
        </div>

        {{-- INFO --}}
        <div style="flex: 1; min-width: 280px; padding-bottom: 0.5rem;">
            <div style="display: flex; gap: 0.5rem; margin-bottom: 0.75rem; flex-wrap: wrap; align-items: center;">
                <span class="badge-age-dark">{{ $movie->age_rating }}</span>
                <span class="badge-format">2D</span>
                <span style="font-size: 0.8rem; color: var(--clr-text-muted); display: flex; align-items: center; gap: 0.3rem; margin-left: 0.5rem; font-family: var(--font-heading); text-transform: uppercase; letter-spacing: 0.5px;">
                    @svg('bx-time', 'bx', ['style' => 'color: var(--clr-primary); font-size: 1.1rem; vertical-align: middle;']) {{ $movie->duration_formatted }}
                </span>
            </div>
            
            <h1 class="font-heading" style="font-size: 2.8rem; font-weight: 700; line-height: 1.1; margin-bottom: 0.75rem; color: #fff; text-shadow: 0 4px 15px rgba(0,0,0,0.9); letter-spacing: 0.5px; text-transform: uppercase;">
                {{ $movie->title }}
            </h1>
            
            <p style="font-size: 0.85rem; color: var(--clr-primary); font-weight: 700; margin-bottom: 1rem; text-transform: uppercase; letter-spacing: 1px; font-family: var(--font-heading);">
                {{ $movie->genre }}
            </p>
            
            <div style="display: flex; align-items: center; gap: 0.5rem;">
                @svg('bxs-star', 'bx', ['style' => 'color: var(--clr-primary); font-size: 1.2rem;'])
                <strong style="font-size: 1.2rem; color: #fff; font-family: var(--font-heading); letter-spacing: 0.5px;">{{ number_format($movie->rating, 1) }}</strong>
                <span class="text-xs text-muted" style="text-transform: uppercase; letter-spacing: 0.8px; font-weight: 600;">/ 10 Rating Cinevora</span>
            </div>
        </div>

        {{-- PLAY TRAILER BUTTON --}}
        @if($movie->trailer_url)
        <div style="flex-shrink: 0; display: flex; align-items: center; justify-content: center; margin-left: auto; padding-bottom: 1.5rem;">
            <button data-trailer="{{ $movie->trailer_url }}" class="play-trailer-btn" aria-label="Play Trailer">
                <div class="play-trailer-circle">
                    @svg('bx-play', 'bx', ['style' => 'font-size: 2.5rem; color: #fff; margin-left: 4px;'])
                </div>
                <span class="play-trailer-label">Play Trailer</span>
            </button>
        </div>
        @endif
    </div>
</div>

{{-- TRAILER MODAL --}}
@if($movie->trailer_url)
<div id="trailerModal" class="trailer-modal">
    <button class="trailer-modal-close" aria-label="Close Trailer">
        @svg('bx-x', 'bx')
    </button>
    <div class="trailer-modal-content">
        <iframe src="" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" allowfullscreen style="width: 100%; height: 100%; border-radius: 8px;"></iframe>
    </div>
</div>
@endif

<div class="container section" style="padding-top: 2.5rem;">
    {{-- SYNOPSIS & ACTORS --}}
    <div style="margin-bottom: 3.5rem; background: var(--clr-surface-2); padding: 2rem; border-radius: var(--radius); border: 1px solid var(--clr-border); box-shadow: 0 8px 24px rgba(0,0,0,0.5);">
        <h3 class="font-heading" style="font-weight: 700; margin-bottom: 1rem; font-size: 1.2rem; text-transform: uppercase; letter-spacing: 1px; color: var(--clr-primary);">Sinopsis</h3>
        <p class="text-muted text-sm" style="line-height: 1.8; font-weight: 500; font-size: 0.9rem;">{{ $movie->synopsis }}</p>
        
        <div style="margin-top: 2rem; display: flex; gap: 4rem; flex-wrap: wrap; border-top: 1px solid var(--clr-border); padding-top: 1.5rem; margin-bottom: 2rem;">
            <div>
                <span class="text-xs text-muted" style="display: block; font-weight: 700; text-transform: uppercase; letter-spacing: 0.8px; margin-bottom: 0.4rem;">Sutradara</span>
                <span style="font-size: 0.95rem; font-weight: 700; color: #fff; text-transform: uppercase; font-family: var(--font-heading); letter-spacing: 0.5px;">{{ $movie->director }}</span>
            </div>
        </div>

        @if(count($movie->cast_list) > 0)
        <div style="border-top: 1px solid var(--clr-border); padding-top: 1.5rem;">
            <h3 class="font-heading" style="font-weight: 700; margin-bottom: 1.5rem; font-size: 1.1rem; text-transform: uppercase; letter-spacing: 1px; color: var(--clr-primary);">Pemeran</h3>
            <div style="display: flex; flex-wrap: wrap; gap: 1.8rem; align-items: flex-start;">
                @foreach($movie->cast_list as $actor)
                    <div class="cast-member">
                        {{-- Avatar Circle --}}
                        @if(!empty($movie->cast_images) && isset($movie->cast_images[$actor]) && $movie->cast_images[$actor])
                            <div class="cast-avatar">
                                <img src="{{ $movie->cast_images[$actor] }}" alt="{{ $actor }}" class="skeleton-img" loading="lazy" style="width: 100%; height: 100%; object-fit: cover; display: block;">
                            </div>
                        @else
                            <div class="cast-avatar cast-initials">
                                {{ App\Models\Movie::getInitials($actor) }}
                            </div>
                        @endif
                        {{-- Actor Name --}}
                        <span class="cast-name">
                            {{ $actor }}
                        </span>
                    </div>
                @endforeach
            </div>
        </div>
        @endif
    </div>

    {{-- SCHEDULES --}}
    @if($movie->is_now_playing && $cinemas->count() > 0)
    <div style="margin-top: 1.5rem;">
        <h2 class="font-heading" style="font-size: 1.8rem; font-weight: 700; margin-bottom: 1.5rem; text-transform: uppercase; letter-spacing: 0.5px; color: #fff; border-left: 4px solid var(--clr-primary); padding-left: 0.75rem; line-height: 1;">Jadwal Tayang</h2>

        {{-- DATE TABS HORIZONTAL --}}
        @if($dates->count() > 0)
        <div style="display: flex; gap: 0.6rem; margin-bottom: 2.5rem; overflow-x: auto; padding-bottom: 0.75rem; scrollbar-width: none;" id="dateTabs">
            @foreach($dates as $i => $date)
                <button class="btn {{ $i === 0 ? 'date-tab-active' : 'date-tab-inactive' }} date-tab"
                    data-date="{{ $date->format('Y-m-d') }}">
                    <span style="display: block; font-size: 0.65rem; text-transform: uppercase; font-weight: 700; letter-spacing: 0.5px; margin-bottom: 0.15rem;">{{ $date->format('D') }}</span>
                    <span style="font-size: 1.1rem; font-weight: 700; font-family: var(--font-heading); letter-spacing: 0.5px; line-height: 1;">{{ $date->format('d M') }}</span>
                </button>
            @endforeach
        </div>
        @endif

        {{-- CINEMA SCHEDULES --}}
        <div style="display: flex; flex-direction: column; gap: 2rem;">
            @foreach($cinemas as $cinema)
                <div class="card" style="border: 1px solid var(--clr-border); border-radius: var(--radius); background: var(--clr-surface); box-shadow: 0 10px 30px rgba(0,0,0,0.8);">
                    <div style="padding: 1.25rem 2rem; border-bottom: 1px solid var(--clr-border); background: var(--clr-surface-2);">
                        <h3 class="font-heading" style="font-weight: 700; font-size: 1.3rem; display: flex; align-items: center; gap: 0.6rem; color: #fff; text-transform: uppercase; letter-spacing: 0.5px;">
                            @svg('bxs-camera-movie', 'bx', ['style' => 'color: var(--clr-primary); font-size: 1.4rem;']) {{ $cinema->name }}
                        </h3>
                    </div>

                    <div style="padding: 2rem; display: flex; flex-direction: column; gap: 2rem;">
                        @foreach($cinema->studios as $studio)
                            <div style="border-bottom: 1px solid var(--clr-border); padding-bottom: 1.5rem; margin-bottom: 0.25rem;" class="studio-section">
                                <div style="display: flex; align-items: center; gap: 0.75rem; margin-bottom: 1.25rem;">
                                    <span style="font-weight: 700; font-size: 0.95rem; color: #fff; text-transform: uppercase; font-family: var(--font-heading); letter-spacing: 0.5px;">{{ $studio->name }}</span>
                                    <span class="badge-studio-type badge-{{ $studio->type === 'imax' ? 'imax' : ($studio->type === 'vip' ? 'vip' : 'regular') }}">
                                        {{ $studio->type_label }}
                                    </span>
                                </div>
        
                                <div style="display: flex; gap: 0.85rem; flex-wrap: wrap;">
                                    @foreach($studio->schedules as $schedule)
                                        <div class="schedule-slot" data-date="{{ $schedule->show_date->format('Y-m-d') }}" style="{{ $schedule->show_date->format('Y-m-d') !== $dates->first()->format('Y-m-d') ? 'display:none;' : '' }}">
                                            @auth
                                                <a href="{{ route('booking.seats', $schedule) }}" class="time-btn">
                                                    {{ $schedule->show_time_formatted }}
                                                </a>
                                            @else
                                                <a href="{{ route('login') }}" class="time-btn">
                                                    {{ $schedule->show_time_formatted }}
                                                </a>
                                            @endauth
                                        </div>
                                    @endforeach
                                </div>
                            </div>
                        @endforeach
                    </div>
                </div>
            @endforeach
        </div>
    </div>
    @elseif(!$movie->is_now_playing && $movie->status === 'coming_soon')
    <div class="text-center" style="padding: 5rem 2rem; background: var(--clr-surface-2); border-radius: var(--radius); border: 1px dashed var(--clr-border);">
        @svg('bx-calendar', 'bx', ['style' => 'font-size: 4rem; margin-bottom: 1.5rem; color: var(--clr-primary); display: block; margin-inline: auto;'])
        <h3 class="font-heading" style="font-weight: 700; color: #fff; font-size: 1.5rem; letter-spacing: 0.5px; text-transform: uppercase;">Segera Tayang</h3>
        <p class="text-muted mt-2 text-sm" style="font-weight: 500;">Menantikan penayangan perdana pada {{ $movie->release_date ? $movie->release_date->format('d M Y') : '-' }}</p>
    </div>
    @else
    <div class="text-center" style="padding: 5rem 2rem; background: var(--clr-surface-2); border-radius: var(--radius); border: 1px dashed var(--clr-border);">
        @svg('bx-info-circle', 'bx', ['style' => 'font-size: 4rem; margin-bottom: 1.5rem; color: var(--clr-primary); display: block; margin-inline: auto;'])
        <h3 class="font-heading" style="font-weight: 700; color: #fff; font-size: 1.5rem; letter-spacing: 0.5px; text-transform: uppercase;">Tidak Ada Jadwal</h3>
        <p class="text-muted mt-2 text-sm" style="font-weight: 500;">Belum ada jadwal penayangan untuk film ini saat ini.</p>
    </div>
    @endif
</div>
@endsection

@push('scripts')
    @vite('resources/js/pages/movie.js')
@endpush

@push('styles')
    @vite('resources/css/pages/movie.css')
@endpush
