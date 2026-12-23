@extends('layouts.app')
@section('title', 'My m.tix - Cinevora')

@section('content')
<section style="background: linear-gradient(180deg, var(--clr-surface-2) 0%, var(--clr-bg) 100%); padding: 3rem 0; border-bottom: 1px solid var(--clr-border);">
    <div class="container" style="max-width: 1024px; display: grid; grid-template-columns: 1fr 1fr; gap: 2rem; align-items: center; justify-content: center;">
        
        {{-- USER PROFILE INFO --}}
        <div style="display: flex; gap: 1.5rem; align-items: center;">
            <div style="width: 80px; height: 80px; background: var(--clr-surface-3); border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: 2.2rem; font-weight: 800; border: 2px solid var(--clr-primary); color: var(--clr-primary); box-shadow: 0 0 20px rgba(188, 163, 116, 0.25); flex-shrink: 0;">
                {{ strtoupper(substr($user->name, 0, 1)) }}
            </div>
            <div>
                <h2 class="font-heading" style="font-size: 1.8rem; font-weight: 800; color: #fff; margin-bottom: 0.35rem; text-transform: uppercase;">{{ $user->name }}</h2>
                <p style="font-size: 0.85rem; color: var(--clr-text-muted); display: flex; align-items: center; gap: 0.35rem; margin-bottom: 0.25rem;">
                    @svg('bx-envelope', 'bx') {{ $user->email }}
                </p>
                <p style="font-size: 0.85rem; color: var(--clr-text-muted); display: flex; align-items: center; gap: 0.35rem;">
                    @svg('bx-phone', 'bx') {{ $user->phone ?? 'Belum mengisi nomor telepon' }}
                </p>
            </div>
        </div>

        {{-- WALLET BALANCE CARD (m.tix style) --}}
        <div class="wallet-card" style="background: linear-gradient(135deg, #1f170f 0%, #120e09 100%); border: 1px solid var(--clr-primary); border-radius: var(--radius-lg); padding: 1.5rem 1.75rem; box-shadow: 0 8px 24px rgba(188,163,116,0.1); position: relative; overflow: hidden; display: flex; justify-content: space-between; align-items: center; min-height: 120px;">
            <div style="position: absolute; right: -20px; top: -20px; font-size: 6rem; opacity: 0.05; pointer-events: none;">💳</div>
            <div>
                <span style="font-family: var(--font-heading); font-size: 0.75rem; font-weight: 800; color: var(--clr-primary); text-transform: uppercase; letter-spacing: 1.5px; display: block; margin-bottom: 0.25rem;">SALDO CINEVORA</span>
                <h3 class="font-heading" style="font-size: 2.2rem; font-weight: 800; color: #fff; line-height: 1;">Rp {{ number_format($user->balance, 0, ',', '.') }}</h3>
                <span style="font-size: 0.75rem; color: var(--clr-text-muted); font-weight: 600; display: block; margin-top: 0.5rem; text-transform: uppercase; letter-spacing: 0.5px;">⭐ Poin: {{ number_format($user->balance / 1000, 0, ',', '.') }} Poin</span>
            </div>
            <div>
                <button data-topup-open class="btn btn-primary btn-sm" style="border-radius: 4px; font-weight: 800; padding: 0.5rem 1.25rem; font-size: 0.75rem; color: #000;">
                    ➕ TOP UP
                </button>
            </div>
        </div>
        
    </div>
</section>

<section class="section" style="padding-top: 2rem;">
    <div class="container" style="max-width: 800px; margin: 0 auto;">
        
        {{-- TAB NAVIGATION --}}
        <div class="profile-tabs" style="display: flex; border-bottom: 1px solid var(--clr-border); margin-bottom: 2.5rem; gap: 0.5rem;">
            <button class="profile-tab-btn active" data-tab="active">
                🎟️ Tiket Aktif
            </button>
            <button class="profile-tab-btn" data-tab="history">
                📜 Riwayat Transaksi
            </button>
            <button class="profile-tab-btn" data-tab="settings">
                ⚙️ Pengaturan
            </button>
        </div>

        {{-- TAB CONTENT 1: ACTIVE TICKETS --}}
        <div data-pane="active" class="tab-pane active">
            @php 
                $activeTxs = $transactions->filter(fn($tx) => $tx->status === 'paid' || $tx->status === 'pending');
            @endphp

            @if($activeTxs->count() > 0)
                <div style="display: flex; flex-direction: column; gap: 1.25rem;">
                    @foreach($activeTxs as $tx)
                        @php $firstTicket = $tx->tickets->first(); @endphp
                        <div class="card profile-tx-card" style="border: 1px solid var(--clr-border); background: var(--clr-surface); box-shadow: 0 4px 15px rgba(0,0,0,0.5); border-radius: var(--radius-lg); overflow: hidden;">
                            <div style="padding: 1rem 1.25rem; border-bottom: 1px solid var(--clr-border); background: var(--clr-surface-2); display: flex; justify-content: space-between; align-items: center;">
                                <span style="font-size: 0.75rem; color: var(--clr-text-muted); font-weight: 700; font-family: monospace;">INV: {{ $tx->invoice_number }}</span>
                                <span class="badge" style="font-size: 0.65rem; font-weight: 800; letter-spacing: 0.5px; background: {{ $tx->status === 'paid' ? 'rgba(16,185,129,0.15)' : 'rgba(188,163,116,0.15)' }}; color: {{ $tx->status === 'paid' ? '#10B981' : 'var(--clr-primary)' }}; border: 1px solid {{ $tx->status === 'paid' ? '#10B981' : 'var(--clr-primary)' }}; padding: 2px 6px; border-radius: 4px; text-transform: uppercase;">
                                    {{ $tx->status }}
                                </span>
                            </div>
                            <div style="padding: 1.25rem; display: flex; gap: 1.25rem; align-items: center;">
                                <div style="width: 50px; height: 72px; background: var(--clr-primary-dim); border: 1px solid var(--clr-border); border-radius: 4px; display: flex; justify-content: center; align-items: center; font-size: 2rem; flex-shrink: 0;">
                                    🎬
                                </div>
                                <div style="flex: 1;">
                                    @if($firstTicket)
                                        <h4 style="font-size: 1.1rem; font-weight: 800; color: #fff; line-height: 1.3;">{{ $firstTicket->schedule->movie->title }}</h4>
                                        <p style="font-size: 0.8rem; color: var(--clr-text-muted); margin-top: 0.25rem; font-weight: 500;">
                                            📍 {{ $firstTicket->schedule->studio->cinema->name }} • {{ $firstTicket->schedule->studio->name }}
                                        </p>
                                        <p style="font-size: 0.8rem; color: #fff; font-weight: 700; margin-top: 0.25rem;">
                                            📅 {{ $firstTicket->schedule->show_date->format('d M Y') }} • 🕐 {{ $firstTicket->schedule->show_time_formatted }}
                                        </p>
                                    @else
                                        <h4 style="font-size: 1.1rem; font-weight: 800; color: #fff;">Pemesanan F&B Kafe</h4>
                                        <p style="font-size: 0.8rem; color: var(--clr-text-muted); margin-top: 0.25rem;">📍 {{ $tx->cafeOrder->cinema->name ?? 'Bioskop Cinevora' }}</p>
                                    @endif
                                </div>
                                <div style="text-align: right;">
                                    <span style="font-size: 0.75rem; color: var(--clr-text-muted); font-weight: 600; display: block;">Total Bayar</span>
                                    <span style="font-size: 1.1rem; font-weight: 800; color: var(--clr-primary);">{{ $tx->formatted_grand_total }}</span>
                                </div>
                            </div>
                            <div style="padding: 0.75rem 1.25rem; border-top: 1px solid var(--clr-border); display: flex; justify-content: flex-end; background: var(--clr-surface-2);">
                                @if($tx->status === 'paid')
                                    <a href="{{ route('checkout.invoice', $tx) }}" class="btn btn-primary btn-sm" style="font-size: 0.75rem; font-weight: 800; padding: 0.4rem 1rem; border-radius: 4px; color: #000; text-transform: uppercase;">Lihat E-Ticket @svg('bx-qr-scan', 'bx', ['style' => 'vertical-align: middle; margin-left: 2px;'])</a>
                                @elseif($tx->status === 'pending')
                                    <a href="{{ route('checkout.index', $tx) }}" class="btn btn-outline btn-sm" style="font-size: 0.75rem; font-weight: 800; padding: 0.4rem 1rem; border-radius: 4px; text-transform: uppercase;">Lanjut Bayar @svg('bx-credit-card', 'bx', ['style' => 'vertical-align: middle; margin-left: 2px;'])</a>
                                @endif
                            </div>
                        </div>
                    @endforeach
                </div>
            @else
                <div style="padding: 4rem 1rem; text-align: center; border: 1px dashed var(--clr-border); border-radius: var(--radius-lg); background: var(--clr-surface);">
                    @svg('bxs-coupon', 'bx', ['style' => 'font-size: 3.5rem; color: var(--clr-text-muted); margin-bottom: 1rem; display: block; margin-inline: auto;'])
                    <p style="font-weight: 800; color: #fff; font-size: 1.1rem; text-transform: uppercase; letter-spacing: 0.5px;">Belum Ada Tiket Aktif</p>
                    <p style="font-size: 0.85rem; color: var(--clr-text-muted); margin-top: 0.25rem;">Tiket bioskop yang baru Anda beli akan muncul di sini.</p>
                    <a href="{{ route('movies.index') }}" class="btn btn-outline btn-sm mt-3" style="border-radius: 4px; font-weight: 700; text-transform: uppercase;">Beli Tiket Sekarang</a>
                </div>
            @endif
        </div>

        {{-- TAB CONTENT 2: TRANSACTION HISTORY --}}
        <div data-pane="history" class="tab-pane">
            @if($transactions->count() > 0)
                <div style="display: flex; flex-direction: column; gap: 1rem;">
                    @foreach($transactions as $tx)
                        @php $firstTicket = $tx->tickets->first(); @endphp
                        <div class="card profile-tx-card" style="border: 1px solid var(--clr-border); background: var(--clr-surface); border-radius: var(--radius-lg); overflow: hidden; opacity: {{ $tx->status === 'cancelled' || $tx->status === 'failed' ? '0.7' : '1' }}">
                            <div style="padding: 0.85rem 1.25rem; border-bottom: 1px solid var(--clr-border); background: var(--clr-surface-2); display: flex; justify-content: space-between; align-items: center;">
                                <span style="font-size: 0.75rem; color: var(--clr-text-muted); font-weight: 700; font-family: monospace;">INV: {{ $tx->invoice_number }}</span>
                                <span class="badge" style="font-size: 0.65rem; font-weight: 800; letter-spacing: 0.5px; background: {{ $tx->status === 'paid' ? 'rgba(16,185,129,0.15)' : ($tx->status === 'pending' ? 'rgba(188,163,116,0.15)' : 'rgba(239,68,68,0.15)') }}; color: {{ $tx->status === 'paid' ? '#10B981' : ($tx->status === 'pending' ? 'var(--clr-primary)' : '#EF4444') }}; border: 1px solid {{ $tx->status === 'paid' ? '#10B981' : ($tx->status === 'pending' ? 'var(--clr-primary)' : '#EF4444') }}; padding: 2px 6px; border-radius: 4px; text-transform: uppercase;">
                                    {{ $tx->status }}
                                </span>
                            </div>
                            <div style="padding: 1.25rem; display: flex; gap: 1.25rem; align-items: center;">
                                <div style="width: 45px; height: 60px; background: var(--clr-surface-2); border: 1px solid var(--clr-border); border-radius: 4px; display: flex; justify-content: center; align-items: center; font-size: 1.6rem; flex-shrink: 0;">
                                    🎬
                                </div>
                                <div style="flex: 1;">
                                    @if($firstTicket)
                                        <h4 style="font-size: 1rem; font-weight: 800; color: #fff; line-height: 1.3;">{{ $firstTicket->schedule->movie->title }}</h4>
                                        <p style="font-size: 0.75rem; color: var(--clr-text-muted); margin-top: 0.25rem;">
                                            {{ $firstTicket->schedule->show_date->format('d M Y') }} • {{ $firstTicket->schedule->studio->cinema->name }}
                                        </p>
                                    @else
                                        <h4 style="font-size: 1rem; font-weight: 800; color: #fff;">Pesanan F&B Kafe</h4>
                                        <p style="font-size: 0.75rem; color: var(--clr-text-muted); margin-top: 0.25rem;">{{ $tx->created_at->format('d M Y') }}</p>
                                    @endif
                                </div>
                                <div style="text-align: right;">
                                    <span style="font-size: 0.95rem; font-weight: 800; color: var(--clr-primary);">{{ $tx->formatted_grand_total }}</span>
                                    <span style="font-size: 0.65rem; color: var(--clr-text-muted); display: block; margin-top: 0.1rem;">via {{ $tx->payment_method ?? 'Gateway' }}</span>
                                </div>
                            </div>
                        </div>
                    @endforeach
                </div>
                @if($transactions->hasPages())
                    <div style="margin-top: 2.5rem; display: flex; justify-content: center;">
                        {{ $transactions->links('pagination::bootstrap-4') }}
                    </div>
                @endif
            @else
                <div style="padding: 4rem 1rem; text-align: center; border: 1px dashed var(--clr-border); border-radius: var(--radius-lg); background: var(--clr-surface);">
                    @svg('bx-receipt', 'bx', ['style' => 'font-size: 3.5rem; color: var(--clr-text-muted); margin-bottom: 1rem; display: block; margin-inline: auto;'])
                    <p style="font-weight: 800; color: #fff; font-size: 1.1rem; text-transform: uppercase;">Belum Ada Transaksi</p>
                </div>
            @endif
        </div>

        {{-- TAB CONTENT 3: SETTINGS --}}
        <div data-pane="settings" class="tab-pane">
            <div class="card" style="border: 1px solid var(--clr-border); background: var(--clr-surface); box-shadow: 0 4px 15px rgba(0,0,0,0.5); border-radius: var(--radius-lg); overflow: hidden;">
                
                {{-- Edit Profile --}}
                <div class="accordion-item">
                    <div class="accordion-header">
                        <div style="display: flex; align-items: center; gap: 0.8rem;">
                            @svg('bx-user', 'bx', ['style' => 'font-size: 1.3rem; color: var(--clr-primary);'])
                            <span style="font-weight: 700; font-size: 0.95rem; color: #fff;">Ubah Data Profil</span>
                        </div>
                        @svg('bx-chevron-down', 'bx text-muted accordion-arrow', ['style' => 'font-size: 1.2rem; transition: transform 0.2s;'])
                    </div>
                    <div class="accordion-body">
                        <form method="POST" action="{{ route('profile.update') }}">
                            @csrf @method('PUT')
                            <div class="form-group">
                                <label class="form-label" for="name">Nama Lengkap</label>
                                <input type="text" id="name" name="name" class="form-input" value="{{ old('name', $user->name) }}" required style="border-radius: 4px;">
                            </div>
                            <div class="form-group">
                                <label class="form-label">Alamat Email (Tidak dapat diubah)</label>
                                <input type="email" class="form-input" value="{{ $user->email }}" disabled style="opacity: 0.5; background: #000; cursor: not-allowed; border-color: var(--clr-border); border-radius: 4px;">
                            </div>
                            <div class="form-group">
                                <label class="form-label" for="phone">Nomor Telepon</label>
                                <input type="text" id="phone" name="phone" class="form-input" value="{{ old('phone', $user->phone) }}" style="border-radius: 4px;">
                            </div>
                            <button type="submit" class="btn btn-primary btn-sm mt-2" style="border-radius:4px; font-weight:700; color:#000;">Simpan Perubahan</button>
                        </form>
                    </div>
                </div>

                {{-- Edit Password --}}
                <div class="accordion-item" style="border-top: 1px solid var(--clr-border);">
                    <div class="accordion-header">
                        <div style="display: flex; align-items: center; gap: 0.8rem;">
                            @svg('bx-lock-alt', 'bx', ['style' => 'font-size: 1.3rem; color: var(--clr-primary);'])
                            <span style="font-weight: 700; font-size: 0.95rem; color: #fff;">Ubah Kata Sandi (Password)</span>
                        </div>
                        @svg('bx-chevron-down', 'bx text-muted accordion-arrow', ['style' => 'font-size: 1.2rem; transition: transform 0.2s;'])
                    </div>
                    <div class="accordion-body">
                        <form method="POST" action="{{ route('profile.updatePassword') }}">
                            @csrf @method('PUT')
                            <div class="form-group">
                                <label class="form-label" for="current_password">Password Saat Ini</label>
                                <input type="password" id="current_password" name="current_password" class="form-input" required style="border-radius: 4px;">
                            </div>
                            <div class="form-group">
                                <label class="form-label" for="password">Password Baru</label>
                                <input type="password" id="password" name="password" class="form-input" required style="border-radius: 4px;">
                            </div>
                            <div class="form-group">
                                <label class="form-label" for="password_confirmation">Konfirmasi Password Baru</label>
                                <input type="password" id="password_confirmation" name="password_confirmation" class="form-input" required style="border-radius: 4px;">
                            </div>
                            <button type="submit" class="btn btn-primary btn-sm mt-2" style="border-radius:4px; font-weight:700; color:#000;">Simpan Password</button>
                        </form>
                    </div>
                </div>
                
                {{-- Logout --}}
                <div style="padding: 1.25rem 1.5rem; display: flex; align-items: center; justify-content: space-between; border-top: 1px solid var(--clr-border);">
                    <form method="POST" action="{{ route('logout') }}" style="width: 100%;">
                        @csrf
                        <button type="submit" style="background: none; border: none; width: 100%; display: flex; align-items: center; justify-content: space-between; color: var(--clr-error); cursor: pointer; padding: 0;">
                            <div style="display: flex; align-items: center; gap: 0.8rem;">
                                @svg('bx-log-out', 'bx', ['style' => 'font-size: 1.3rem;'])
                                <span style="font-weight: 700; font-size: 0.95rem;">Keluar Dari Akun</span>
                            </div>
                            @svg('bx-chevron-right', 'bx', ['style' => 'font-size: 1.2rem;'])
                        </button>
                    </form>
                </div>
            </div>
        </div>

    </div>
</section>

{{-- TOP UP MODAL --}}
<div id="topUpModal" style="display: none; position: fixed; inset: 0; z-index: 1000; background: rgba(0,0,0,0.85); backdrop-filter: blur(8px); align-items: center; justify-content: center; padding: 1.5rem;">
    <div class="card" style="width: 100%; max-width: 420px; background: var(--clr-surface); border: 1px solid var(--clr-border); box-shadow: 0 10px 40px rgba(0,0,0,0.8); border-radius: var(--radius-lg); overflow: hidden;">
        <div style="padding: 1.25rem 1.5rem; border-bottom: 1px solid var(--clr-border); display: flex; justify-content: space-between; align-items: center; background: var(--clr-surface-2);">
            <h3 class="font-heading" style="font-weight: 800; font-size: 1.1rem; color: #fff; text-transform: uppercase; letter-spacing: 0.5px;">💰 Top Up Saldo Cinevora</h3>
            <button data-topup-close class="btn btn-ghost btn-sm" style="color: var(--clr-text-muted); font-size: 1.3rem; padding: 0;">✕</button>
        </div>
        <form method="POST" action="{{ route('profile.topup') }}" style="padding: 1.5rem;">
            @csrf
            <div class="form-group" style="margin-bottom: 1.5rem;">
                <label class="form-label">Pilih Nominal Top Up</label>
                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 0.5rem; margin-bottom: 1rem;">
                    <button type="button" class="btn btn-outline btn-sm" style="border-radius: 4px;" data-amount="50000">Rp 50.000</button>
                    <button type="button" class="btn btn-outline btn-sm" style="border-radius: 4px;" data-amount="100000">Rp 100.000</button>
                    <button type="button" class="btn btn-outline btn-sm" style="border-radius: 4px;" data-amount="200000">Rp 200.000</button>
                    <button type="button" class="btn btn-outline btn-sm" style="border-radius: 4px;" data-amount="500000">Rp 500.000</button>
                </div>
                <label class="form-label" for="topup_amount_input">Atau Masukkan Nominal Kustom (Min Rp 10.000)</label>
                <div style="position: relative;">
                    <span style="position: absolute; left: 1rem; top: 50%; transform: translateY(-50%); font-weight: 700; color: #fff; font-size: 0.9rem;">Rp</span>
                    <input type="number" id="topup_amount_input" name="amount" class="form-input" min="10000" max="10000000" required placeholder="0" style="padding-left: 2.5rem; font-weight: 700; font-size: 1.1rem; border-radius: 4px; height: 46px;">
                </div>
            </div>
            <button type="submit" class="btn btn-primary btn-block" style="padding: 0.85rem; border-radius: 4px; font-weight: 800; text-transform: uppercase; color: #000;">PROSES TOP UP</button>
        </form>
    </div>
</div>
@endsection

@push('styles')
    @vite('resources/css/pages/profile.css')
@endpush

@push('scripts')
    @vite('resources/js/pages/profile.js')
@endpush
