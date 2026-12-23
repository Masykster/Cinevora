<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\SoftDeletes;
use Carbon\Carbon;

class Schedule extends Model
{
    use SoftDeletes;
    protected $fillable = [
        'movie_id',
        'studio_id',
        'show_date',
        'show_time',
        'price_weekday',
        'price_weekend',
        'is_active',
    ];

    protected function casts(): array
    {
        return [
            'show_date' => 'date',
            'is_active' => 'boolean',
        ];
    }

    // === Relationships ===

    public function movie(): BelongsTo
    {
        return $this->belongsTo(Movie::class)->withTrashed();
    }

    public function studio(): BelongsTo
    {
        return $this->belongsTo(Studio::class)->withTrashed();
    }

    public function tickets(): HasMany
    {
        return $this->hasMany(Ticket::class);
    }

    // === Scopes ===

    public function scopeActive($query)
    {
        return $query->where('is_active', true);
    }

    public function scopeUpcoming($query)
    {
        return $query->where('show_date', '>=', now()->toDateString());
    }

    // Both scopes compare the columns themselves (no CONCAT) so the show_date indexes apply.

    public function scopeBookable($query)
    {
        $cutoff = now()->addMinutes(5);

        return $query->where('is_active', true)
            ->where('show_date', '>=', $cutoff->toDateString())
            ->where(fn ($q) => $q
                ->where('show_date', '>', $cutoff->toDateString())
                ->orWhere('show_time', '>=', $cutoff->toTimeString()));
    }

    public function scopeClosed($query)
    {
        $cutoff = now()->addMinutes(5);

        return $query->where('show_date', '<=', $cutoff->toDateString())
            ->where(fn ($q) => $q
                ->where('show_date', '<', $cutoff->toDateString())
                ->orWhere('show_time', '<', $cutoff->toTimeString()));
    }

    // === Helpers ===

    public function getIsBookableAttribute(): bool
    {
        if (!$this->is_active) {
            return false;
        }

        $showDatetime = Carbon::parse($this->show_date->format('Y-m-d') . ' ' . $this->show_time);
        return now()->addMinutes(5)->lessThanOrEqualTo($showDatetime);
    }

    /**
     * Get the applicable price based on the show date (weekday vs weekend).
     */
    public function getPriceAttribute(): int
    {
        $dayOfWeek = Carbon::parse($this->show_date)->dayOfWeek;
        // Saturday = 6, Sunday = 0
        return in_array($dayOfWeek, [0, 6]) ? $this->price_weekend : $this->price_weekday;
    }

    public function getShowTimeFormattedAttribute(): string
    {
        return Carbon::parse($this->show_time)->format('H:i');
    }

    /**
     * Get booked seat IDs for this schedule. Seats of an expired order are free again.
     */
    public function getBookedSeatIds(): array
    {
        return $this->tickets()
            ->whereHas('transaction', fn ($q) => $q->active())
            ->pluck('seat_id')
            ->toArray();
    }
}
