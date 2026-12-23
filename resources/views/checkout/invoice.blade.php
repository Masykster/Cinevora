@extends('layouts.app')
@section('title', 'E-Ticket - Cinevora')

@section('content')
<section class="section" style="max-width: 480px; margin: 0 auto; padding-top: 1.5rem;">
    <div class="container">
        {{-- SUCCESS HEADER --}}
        <div class="text-center" style="margin-bottom: 2rem;">
            <div class="success-checkmark">
                <svg viewBox="0 0 52 52" style="width: 56px; height: 56px;">
                    <circle class="checkmark-circle" cx="26" cy="26" r="25" fill="none"/>
                    <path class="checkmark-check" fill="none" d="M14.1 27.2l7.1 7.2 16.7-16.8"/>
                </svg>
            </div>
            <h1 class="font-heading" style="font-size: 1.5rem; font-weight: 800; text-transform: uppercase; color: #fff; letter-spacing: 1px; margin-top: 1rem;">Pembayaran Berhasil</h1>
            <p class="text-muted" style="font-size: 0.78rem; margin-top: 0.35rem; font-weight: 500;">Simpan e-ticket ini untuk masuk bioskop</p>
        </div>

        {{-- ═══════════════════════════════════════ --}}
        {{-- E-TICKET CARD (captured as image)      --}}
        {{-- ═══════════════════════════════════════ --}}
        @php $firstTicket = $transaction->tickets->first(); @endphp
        <div id="eTicketCard" class="eticket-card">

            {{-- TICKET TOP: BRAND + MOVIE INFO --}}
            @if($firstTicket)
                <div class="eticket-header">
                    {{-- Brand Row --}}
                    <div style="display: flex; align-items: center; justify-content: space-between; margin-bottom: 1.25rem;">
                        <span style="font-family: var(--font-heading); font-size: 1.15rem; font-weight: 700; color: #fff; text-transform: lowercase; letter-spacing: 0.5px;">cine<span style="color: var(--clr-primary);">vora</span></span>
                        <span style="font-size: 0.6rem; font-weight: 700; color: rgba(255,255,255,0.35); text-transform: uppercase; letter-spacing: 2px;">E-TICKET</span>
                    </div>

                    {{-- Movie Info: Poster + Details --}}
                    <div style="display: flex; gap: 1rem; align-items: flex-start;">
                        {{-- Poster --}}
                        <div class="eticket-poster">
                            {{-- The query keeps this apart from the copy other pages cached without CORS, which the canvas could not read. --}}
                            <img src="{{ str_replace('/t/p/w500/', '/t/p/w342/', $firstTicket->schedule->movie->poster_url) }}?ticket" alt="{{ $firstTicket->schedule->movie->title }}" style="width: 100%; height: 100%; object-fit: cover; display: block;" crossorigin="anonymous">
                        </div>

                        {{-- Details --}}
                        <div style="flex: 1; min-width: 0;">
                            <h2 class="font-heading" style="font-size: 1.2rem; font-weight: 800; color: var(--clr-primary); text-transform: uppercase; letter-spacing: 0.5px; line-height: 1.2; margin-bottom: 0.85rem;">
                                {{ $firstTicket->schedule->movie->title }}
                            </h2>

                            <div class="eticket-detail-grid">
                                <div class="eticket-detail-item">
                                    <span class="eticket-icon">@svg('bx-calendar', 'bx')</span>
                                    <div>
                                        <span class="eticket-label">Tanggal</span>
                                        <span class="eticket-value">{{ $firstTicket->schedule->show_date->translatedFormat('l, d M Y') }}</span>
                                    </div>
                                </div>
                                <div class="eticket-detail-item">
                                    <span class="eticket-icon">@svg('bx-time-five', 'bx')</span>
                                    <div>
                                        <span class="eticket-label">Jam</span>
                                        <span class="eticket-value">{{ $firstTicket->schedule->show_time_formatted }}</span>
                                    </div>
                                </div>
                                <div class="eticket-detail-item">
                                    <span class="eticket-icon">@svg('bx-buildings', 'bx')</span>
                                    <div>
                                        <span class="eticket-label">Bioskop</span>
                                        <span class="eticket-value">{{ $firstTicket->schedule->studio->cinema->name }}</span>
                                    </div>
                                </div>
                                <div class="eticket-detail-item">
                                    <span class="eticket-icon">@svg('bx-tv', 'bx')</span>
                                    <div>
                                        <span class="eticket-label">Studio</span>
                                        <span class="eticket-value">{{ $firstTicket->schedule->studio->name }}</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    {{-- Seat Badges --}}
                    <div style="margin-top: 1rem; padding-top: 1rem; border-top: 1px solid rgba(255,255,255,0.06);">
                        <span class="eticket-label" style="display: block; margin-bottom: 0.5rem;">Kursi</span>
                        <div style="display: flex; gap: 0.4rem; flex-wrap: wrap;">
                            @foreach($transaction->tickets as $ticket)
                                <span class="seat-badge">{{ $ticket->seat->code }}</span>
                            @endforeach
                        </div>
                    </div>
                </div>

            @else
                {{-- CAFE ONLY HEADER --}}
                <div class="eticket-header" style="background: linear-gradient(160deg, #1c1308 0%, #0d0a04 100%);">
                    <div style="display: flex; align-items: center; justify-content: space-between; margin-bottom: 1rem;">
                        <span style="font-family: var(--font-heading); font-size: 1.15rem; font-weight: 700; color: #fff; text-transform: lowercase; letter-spacing: 0.5px;">cine<span style="color: var(--clr-primary);">vora</span></span>
                        <span style="font-size: 0.6rem; font-weight: 700; color: rgba(255,255,255,0.35); text-transform: uppercase; letter-spacing: 2px;">CAFE ORDER</span>
                    </div>
                    <h2 class="font-heading" style="font-size: 1.5rem; font-weight: 800; color: var(--clr-primary); text-transform: uppercase; text-align: center; padding: 1rem 0;">
                        PESANAN CAFE
                    </h2>
                    <p class="text-center" style="color: rgba(255,255,255,0.5); font-size: 0.8rem; font-weight: 600;">
                        {{ $transaction->cafeOrder->cinema->name ?? 'Bioskop Cinevora' }}
                    </p>
                </div>
            @endif

            {{-- TEAR LINE (perforation effect) --}}
            <div class="eticket-tear">
                <div class="tear-circle tear-left"></div>
                <div class="tear-line"></div>
                <div class="tear-circle tear-right"></div>
            </div>

            {{-- QR CODE SECTION --}}
            <div class="eticket-qr-section">
                <img src="{{ $qr }}" alt="Kode QR tiket" width="160" height="160" style="margin: 0 auto;">

                {{-- Booking Code --}}
                <div style="margin-top: 1rem;">
                    <span style="font-size: 0.7rem; color: #888; font-weight: 600; display: block; text-transform: uppercase; letter-spacing: 1px;">Kode Booking</span>
                    <span class="font-heading" style="font-size: 2.2rem; font-weight: 800; color: #111; letter-spacing: 4px; line-height: 1.3;">{{ $transaction->booking_code }}</span>
                </div>
            </div>

            {{-- INSTRUCTIONS --}}
            <div class="eticket-instructions">
                <div style="display: flex; align-items: center; gap: 0.5rem; margin-bottom: 0.65rem;">
                    @svg('bx-info-circle', 'bx', ['style' => 'font-size: 1.1rem; color: var(--clr-primary);'])
                    <span style="font-weight: 800; color: #333; font-size: 0.8rem; text-transform: uppercase; letter-spacing: 0.5px;">Cara {{ $firstTicket ? 'mencetak tiket' : 'mengambil pesanan' }}</span>
                </div>
                <ol style="margin: 0; padding-left: 1.2rem; font-size: 0.72rem; color: #555; line-height: 1.9; font-weight: 500;">
                    <li>Kunjungi {{ $firstTicket ? 'kios' : 'area cafe' }} CINEVORA di bioskop</li>
                    <li>Tunjukkan kode QR atau masukkan kode booking</li>
                    <li>{{ $firstTicket ? 'Tiket tercetak otomatis & pesanan F&B siap diambil' : 'Pesanan akan segera disiapkan' }}</li>
                </ol>
            </div>
        </div>

        {{-- ═══════════════════════════════════════ --}}
        {{-- PAYMENT SUMMARY                        --}}
        {{-- ═══════════════════════════════════════ --}}
        <div class="invoice-summary-card">
            <div class="invoice-summary-header">
                <h3 class="font-heading" style="font-weight: 800; font-size: 0.85rem; color: #fff; text-transform: uppercase; letter-spacing: 1px;">Ringkasan Pembayaran</h3>
            </div>
            <div style="padding: 1.25rem 1.5rem;">
                @if($transaction->tickets->count() > 0)
                <div class="invoice-row">
                    <span class="text-muted text-sm">Tiket ({{ $transaction->tickets->count() }}x)</span>
                    <span class="text-sm" style="color: #fff; font-weight: 700;">Rp {{ number_format($transaction->ticket_total, 0, ',', '.') }}</span>
                </div>
                @endif
                @if($transaction->orderItems->count() > 0)
                <div class="invoice-row">
                    <span class="text-muted text-sm">Camilan ({{ $transaction->orderItems->sum('quantity') }} item)</span>
                    <span class="text-sm" style="color: #fff; font-weight: 700;">Rp {{ number_format($transaction->fnb_total, 0, ',', '.') }}</span>
                </div>
                @endif
                @if($transaction->discount > 0)
                <div class="invoice-row">
                    <span style="color: #34d399; font-weight: 600; font-size: 0.85rem;">Diskon ({{ $transaction->voucher->code }})</span>
                    <span style="color: #34d399; font-weight: 700; font-size: 0.85rem;">-Rp {{ number_format($transaction->discount, 0, ',', '.') }}</span>
                </div>
                @endif
                <div class="invoice-total-row">
                    <span class="font-heading" style="font-weight: 800; color: #fff; text-transform: uppercase; font-size: 0.9rem;">Total</span>
                    <span class="font-heading" style="font-size: 1.3rem; font-weight: 800; color: var(--clr-primary);">Rp {{ number_format($transaction->grand_total, 0, ',', '.') }}</span>
                </div>
                <div style="margin-top: 0.75rem; display: flex; align-items: center; gap: 0.5rem;">
                    <span class="paid-badge">✓ LUNAS</span>
                    @if($transaction->payment_method)
                    <span class="text-xs text-muted">via {{ $transaction->payment_method }}</span>
                    @endif
                </div>
            </div>
        </div>

        {{-- F&B STATUS --}}
        @if($transaction->orderItems->count() > 0 && $transaction->cafeOrder)
        <div class="invoice-summary-card" style="margin-top: 0.75rem;">
            <div style="padding: 1rem 1.5rem; display: flex; justify-content: space-between; align-items: center;">
                <span class="text-sm" style="font-weight: 700; color: #fff; display: flex; align-items: center; gap: 0.4rem;">
                    @svg('bx-coffee-togo', 'bx', ['style' => 'color: var(--clr-primary); font-size: 1.1rem;']) Status Pesanan F&B
                </span>
                <span class="badge" style="background: rgba(188, 163, 116, 0.12); color: var(--clr-primary); font-weight: 800; font-size: 0.65rem; padding: 0.25rem 0.6rem; border: 1px solid rgba(188, 163, 116, 0.25);">{{ $transaction->cafeOrder->status_badge }}</span>
            </div>
        </div>
        @endif

        {{-- ACTION BUTTONS --}}
        <div style="margin-top: 1.5rem; display: flex; flex-direction: column; gap: 0.65rem; padding-bottom: 1rem;">
            <button class="btn btn-primary btn-block" id="downloadBtn" data-filename="Cinevora-Ticket-{{ $transaction->booking_code }}.png" style="padding: 0.85rem; border-radius: var(--radius); font-weight: 800; text-transform: uppercase; letter-spacing: 1px; font-size: 0.8rem;">
                @svg('bx-download', 'bx', ['style' => 'font-size: 1.1rem;']) Simpan E-Ticket
            </button>
            <div style="display: flex; gap: 0.65rem;">
                <a href="{{ route('home') }}" class="btn btn-outline" style="flex: 1; border-radius: var(--radius); font-weight: 700; text-transform: uppercase; letter-spacing: 0.5px; font-size: 0.72rem; padding: 0.7rem;">
                    @svg('bx-home', 'bx') Beranda
                </a>
                <a href="{{ route('profile.index') }}" class="btn btn-outline" style="flex: 1; border-radius: var(--radius); font-weight: 700; text-transform: uppercase; letter-spacing: 0.5px; font-size: 0.72rem; padding: 0.7rem;">
                    @svg('bx-receipt', 'bx') Riwayat
                </a>
            </div>
        </div>
    </div>
</section>
@endsection

@push('styles')
    @vite('resources/css/pages/invoice.css')
@endpush

@push('scripts')
    @vite('resources/js/pages/invoice.js')
@endpush
