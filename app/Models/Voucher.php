<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\SoftDeletes;
use Carbon\Carbon;

class Voucher extends Model
{
    use SoftDeletes;

    protected $fillable = [
        'code',
        'description',
        'type',
        'value',
        'target',
        'quota',
        'used_count',
        'min_purchase',
        'max_discount',
        'valid_from',
        'valid_until',
        'is_active',
    ];

    protected function casts(): array
    {
        return [
            'valid_from' => 'date',
            'valid_until' => 'date',
            'is_active' => 'boolean',
        ];
    }

    // === Relationships ===

    public function transactions(): HasMany
    {
        return $this->hasMany(Transaction::class);
    }

    // === Validation ===

    /**
     * Check if the voucher can be used (general validity).
     */
    public function isValid(): bool
    {
        $now = Carbon::now();

        return $this->is_active
            && $this->used_count < $this->quota
            && $now->between($this->valid_from, $this->valid_until);
    }

    /**
     * Why this voucher cannot be used on a transaction, or null when it can.
     *
     * @param  int  $amount  the part of the order the voucher counts towards
     */
    public function rejectionReason(Transaction $transaction, int $amount): ?string
    {
        return match (true) {
            !$this->isValid() => 'Voucher sudah tidak berlaku atau kuota habis.',
            $this->isClaimedOutside($transaction) => 'Anda sudah pernah menggunakan voucher ini, atau sedang memakainya di transaksi lain.',
            $amount <= 0, $amount < $this->min_purchase => 'Voucher tidak memenuhi syarat minimum pembelian.',
            default => null,
        };
    }

    /**
     * Each customer gets a voucher once, counting orders that are still open.
     */
    private function isClaimedOutside(Transaction $transaction): bool
    {
        return $this->transactions()
            ->active()
            ->where('user_id', $transaction->user_id)
            ->whereKeyNot($transaction->id)
            ->exists();
    }

    /**
     * Calculate discount amount (with cap via max_discount).
     */
    public function calculateDiscount(int $amount): int
    {
        if ($this->type === 'percentage') {
            $discount = (int) round($amount * $this->value / 100);

            // Apply max_discount cap if set
            if ($this->max_discount && $discount > $this->max_discount) {
                $discount = $this->max_discount;
            }

            return $discount;
        }

        // Fixed amount: discount cannot exceed the total
        return min($this->value, $amount);
    }

    // === Helpers ===

    public function getStatusLabelAttribute(): string
    {
        if (!$this->is_active) return 'Inactive';
        if ($this->used_count >= $this->quota) return 'Sold Out';
        if (Carbon::now()->gt($this->valid_until)) return 'Expired';
        if (Carbon::now()->lt($this->valid_from)) return 'Upcoming';
        return 'Active';
    }
}
