<?php

namespace App\Http\Controllers;

use App\Models\Cinema;
use App\Models\Movie;
use Illuminate\Http\Request;

class MovieController extends Controller
{
    public function index(Request $request)
    {
        // Query strings can also arrive as arrays; treat those as not given.
        [$status, $genre, $search] = array_map(
            fn (string $key) => is_string($request->query($key)) ? $request->query($key) : '',
            ['status', 'genre', 'search'],
        );

        $movies = Movie::query()
            ->when($status === 'coming_soon', fn ($q) => $q->comingSoon())
            ->when($status === 'ended', fn ($q) => $q->where('status', 'ended'))
            ->when(! in_array($status, ['coming_soon', 'ended'], true), fn ($q) => $q->nowPlaying())
            ->when($genre !== '', fn ($q) => $q->where('genre', 'like', "%{$genre}%"))
            ->when($search !== '', fn ($q) => $q->whereAny(['title', 'director'], 'like', "%{$search}%"))
            ->orderBy('release_date', 'desc')
            ->paginate(12)
            ->withQueryString();

        return view('movies.index', compact('movies', 'status', 'search'));
    }

    public function show(Movie $movie)
    {
        // Get cinemas that have schedules for this movie
        $cinemas = Cinema::active()
            ->whereHas('studios.schedules', function ($q) use ($movie) {
                $q->where('movie_id', $movie->id)
                  ->bookable();
            })
            ->with(['studios' => function ($q) use ($movie) {
                $q->whereHas('schedules', function ($sq) use ($movie) {
                    $sq->where('movie_id', $movie->id)
                       ->bookable();
                });
                $q->with(['schedules' => function ($sq) use ($movie) {
                    $sq->where('movie_id', $movie->id)
                       ->bookable()
                       ->orderBy('show_date')
                       ->orderBy('show_time');
                }]);
            }])
            ->get();

        // The date tabs cover exactly the schedules loaded above
        $dates = $cinemas->flatMap->studios
            ->flatMap->schedules
            ->pluck('show_date')
            ->unique(fn ($date) => $date->toDateString())
            ->sort()
            ->take(7)
            ->values();

        return view('movies.show', compact('movie', 'cinemas', 'dates'));
    }
}
