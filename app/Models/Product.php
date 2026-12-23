<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\SoftDeletes;
use Illuminate\Support\Facades\Storage;

class Product extends Model
{
    use SoftDeletes;

    protected $fillable = [
        'category_id',
        'name',
        'description',
        'price',
        'stock',
        'image',
        'is_available',
    ];

    protected function casts(): array
    {
        return [
            'stock' => 'integer',
            'is_available' => 'boolean',
        ];
    }

    // === Relationships ===

    public function category(): BelongsTo
    {
        return $this->belongsTo(Category::class);
    }

    public function orderItems(): HasMany
    {
        return $this->hasMany(OrderItem::class);
    }

    // === Scopes ===

    public function scopeAvailable($query)
    {
        return $query->where('is_available', true);
    }

    // === Stock Management ===
    // A null stock is not tracked (unlimited); zero means sold out.

    /**
     * Check if enough stock is available.
     */
    public function hasStock(int $quantity = 1): bool
    {
        return $this->is_available && ($this->stock === null || $this->stock >= $quantity);
    }

    /**
     * Decrement stock atomically at the database level to prevent race conditions.
     */
    public function decrementStock(int $quantity): bool
    {
        if ($this->stock === null) {
            return true;
        }

        $affected = static::where('id', $this->id)
            ->where('stock', '>=', $quantity)
            ->decrement('stock', $quantity);

        return $affected > 0;
    }

    /**
     * Increment stock back (on cancel/remove).
     */
    public function incrementStock(int $quantity): void
    {
        if ($this->stock !== null) {
            $this->increment('stock', $quantity);
        }
    }

    // === Helpers ===

    public function getImageUrlAttribute(): string
    {
        if ($this->image) {
            // Full URL already (http/https)
            if (str_starts_with($this->image, 'http')) {
                return $this->image;
            }
            // Supabase relative path (e.g. "products/xxx.png")
            return Storage::disk('supabase')->url($this->image);
        }
        return asset('images/placeholder-food.jpg');
    }

    public function getFormattedPriceAttribute(): string
    {
        return 'Rp ' . number_format($this->price, 0, ',', '.');
    }
}
