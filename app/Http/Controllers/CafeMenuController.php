<?php

namespace App\Http\Controllers;

use App\Models\Category;
use App\Models\Cinema;

class CafeMenuController extends Controller
{
    public function index()
    {
        $categories = Category::where('is_active', true)->with(['products' => function ($q) {
            $q->available()->orderBy('name');
        }])->get();

        $cinemas = Cinema::orderBy('name')->get(['id', 'name']);

        return view('cafe.menu', compact('categories', 'cinemas'));
    }
}
