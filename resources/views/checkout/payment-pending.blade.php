@extends('layouts.app')
@section('title', 'Menunggu Pembayaran - Cinevora')

@section('content')
<section class="section" style="max-width: 480px; margin: 0 auto; padding-top: 1.5rem;">
    <div class="container">
        {{-- PENDING HEADER --}}
        <div class="text-center" style="margin-bottom: 2rem;">
            <div class="pending-pulse-ring">
                <div class="pending-icon-inner">
                    @svg('bx-time-five', 'bx', ['style' => 'font-size: 2rem; color: var(--clr-primary);'])
                </div>
            </div>
            <h1 class="font-heading" style="font-size: 1.5rem; font-weight: 800; text-transform: uppercase; color: #fff; letter-spacing: 1px; margin-top: 1.25rem;">Menunggu Pembayaran</h1>
            <p class="text-muted" style="font-size: 0.78rem; margin-top: 0.35rem; font-weight: 500;">Selesaikan pembayaran Anda untuk mendapatkan e-ticket</p>
        </div>

        {{-- TRANSACTION CARD --}}
        <div class="pending-card">
            {{-- Invoice + Total Header --}}
            <div class="pending-card-header">
                <div style="display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 0.5rem;">
                    <div>
                        <span class="pending-label">Invoice</span>
                        <p style="font-family: 'Courier New', monospace; font-size: 0.85rem; font-weight: 800; color: #fff; margin-top: 0.15rem;">{{ $transaction->invoice_number }}</p>
                    </div>
                    <div style="text-align: right;">
                        <span class="pending-label">Total Bayar</span>
                        <p class="font-heading" style="font-size: 1.4rem; font-weight: 800; color: var(--clr-primary); margin-top: 0.15rem;">
                            Rp {{ number_format($transaction->grand_total, 0, ',', '.') }}
                        </p>
                    </div>
                </div>
            </div>

            {{-- Movie Info --}}
            @php $firstTicket = $transaction->tickets->first(); @endphp
            @if($firstTicket)
            <div class="pending-movie-info">
                <h4 class="font-heading" style="font-weight: 800; font-size: 1.05rem; color: #fff; margin-bottom: 0.4rem; text-transform: uppercase; letter-spacing: 0.5px;">{{ $firstTicket->schedule->movie->title }}</h4>
                <p class="text-muted" style="font-size: 0.8rem; font-weight: 500; display: flex; align-items: center; gap: 0.35rem; flex-wrap: wrap;">
                    <span>{{ $firstTicket->schedule->studio->cinema->name }}</span>
                    <span style="color: var(--clr-primary);">·</span>
                    <span>{{ $firstTicket->schedule->show_date->format('d M Y') }}</span>
                    <span style="color: var(--clr-primary);">·</span>
                    <span>{{ $firstTicket->schedule->show_time_formatted }}</span>
                </p>
                <div style="display: flex; gap: 0.35rem; flex-wrap: wrap; margin-top: 0.65rem;">
                    @foreach($transaction->tickets as $ticket)
                        <span class="pending-seat-badge">{{ $ticket->seat->code }}</span>
                    @endforeach
                </div>
            </div>
            @endif

            {{-- Status & Actions --}}
            <div style="padding: 1.75rem 1.5rem; text-align: center;">
                <div id="statusMessage" style="margin-bottom: 1.25rem;"
                     data-status-url="{{ route('checkout.checkStatus', $transaction) }}"
                     data-invoice-url="{{ route('checkout.invoice', $transaction) }}">
                    <div class="pending-status-badge">
                        <span class="pending-dot"></span>
                        MENUNGGU PEMBAYARAN
                    </div>
                </div>
                <template id="paidTemplate">
                    <div class="pending-status-badge" style="background: rgba(16, 185, 129, 0.1); color: #10B981; border-color: rgba(16, 185, 129, 0.3);">
                        <span class="pending-dot" style="background: #10B981;"></span>
                        PEMBAYARAN BERHASIL
                    </div>
                </template>

                <a href="{{ $transaction->xendit_invoice_url }}" target="_blank" class="btn btn-primary btn-block" style="padding: 0.9rem; border-radius: var(--radius); font-weight: 800; text-transform: uppercase; letter-spacing: 1px; font-size: 0.8rem; margin-bottom: 0.65rem;">
                    @svg('bx-credit-card', 'bx', ['style' => 'font-size: 1.1rem;']) Lanjutkan Pembayaran
                </a>

                <form method="POST" action="{{ route('checkout.cancel', $transaction) }}">
                    @csrf
                    <button type="submit" class="btn btn-ghost btn-block btn-sm" style="color: var(--clr-error); font-weight: 700; text-transform: uppercase; letter-spacing: 0.5px;" onclick="return confirm('Batalkan transaksi booking ini?')">
                        Batalkan Transaksi
                    </button>
                </form>
            </div>
        </div>

        <p class="text-center text-xs text-muted mt-3" style="line-height: 1.7;">
            Halaman ini akan otomatis redirect setelah pembayaran berhasil.<br>
            Jangan tutup halaman ini.
        </p>
    </div>
</section>
@endsection

@push('scripts')
    @vite('resources/js/pages/payment-pending.js')
@endpush

@push('styles')
    @vite('resources/css/pages/payment-pending.css')
@endpush
