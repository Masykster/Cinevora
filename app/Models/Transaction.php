<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\Relations\HasOne;
use Illuminate\Support\Str;

class Transaction extends Model
{
    protected $fillable = [
        'user_id',
        'voucher_id',
        'invoice_number',
        'total',
        'discount',
        'grand_total',
        'status',
        'paid_at',
        'expires_at',
        'xendit_invoice_id',
        'xendit_invoice_url',
        'payment_method',
        'booking_code',
    ];

    protected function casts(): array
    {
        return [
            'paid_at' => 'datetime',
            'expires_at' => 'datetime',
        ];
    }

    // === Relationships ===

    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class);
    }

    public function voucher(): BelongsTo
    {
        return $this->belongsTo(Voucher::class)->withTrashed();
    }

    public function tickets(): HasMany
    {
        return $this->hasMany(Ticket::class);
    }

    public function orderItems(): HasMany
    {
        return $this->hasMany(OrderItem::class);
    }

    public function cafeOrder(): HasOne
    {
        return $this->hasOne(CafeOrder::class);
    }

    // === Scopes ===

    public function scopePaid($query)
    {
        return $query->where('status', 'paid');
    }

    public function scopePending($query)
    {
        return $query->where('status', 'pending');
    }

    public function scopeExpired($query)
    {
        return $query->where('status', 'pending')
            ->where('expires_at', '<', now());
    }

    /**
     * Transactions that still hold their seats and voucher: paid, or pending with time left.
     */
    public function scopeActive($query)
    {
        return $query->where(fn ($q) => $q
            ->where('status', 'paid')
            ->orWhere(fn ($pending) => $pending
                ->where('status', 'pending')
                ->where(fn ($time) => $time->whereNull('expires_at')->orWhere('expires_at', '>', now()))));
    }

    // === Reservation Logic ===

    /**
     * Check if this pending transaction has expired.
     */
    public function isExpired(): bool
    {
        return $this->status === 'pending'
            && $this->expires_at
            && $this->expires_at->isPast();
    }

    /**
     * Get the remaining seconds before expiry.
     */
    public function getRemainingSecondsAttribute(): int
    {
        if (!$this->expires_at || $this->status !== 'pending') {
            return 0;
        }

        return max(0, (int) now()->diffInSeconds($this->expires_at, false));
    }

    // === Helpers ===

    public static function generateInvoiceNumber(): string
    {
        return 'INV-'.now()->format('Ymd').'-'.Str::upper(Str::random(8));
    }

    public function getFormattedGrandTotalAttribute(): string
    {
        return 'Rp ' . number_format($this->grand_total, 0, ',', '.');
    }

    /**
     * Code typed in at the kiosk, so it leaves out characters that look alike (0/O, 1/I).
     */
    public static function generateBookingCode(): string
    {
        $alphabet = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';

        do {
            $code = '';
            for ($i = 0; $i < 8; $i++) {
                $code .= $alphabet[random_int(0, 31)];
            }
        } while (static::where('booking_code', $code)->exists());

        return $code;
    }

    public function getTicketTotalAttribute(): int
    {
        return $this->tickets->sum('price');
    }

    public function getFnbTotalAttribute(): int
    {
        return $this->orderItems->sum('subtotal');
    }
}
