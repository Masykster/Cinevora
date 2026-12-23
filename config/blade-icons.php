<?php

return [

    // The Boxicons (MIT) used on the public pages, named bx-* and bxs-* as in the original font.
    'sets' => [
        'boxicons' => ['path' => 'resources/svg/bx', 'prefix' => 'bx'],
        'boxicons-solid' => ['path' => 'resources/svg/bxs', 'prefix' => 'bxs'],
    ],

    'class' => '',

    'attributes' => [],

    'components' => [

        // Icons are rendered with @svg(). Without this, every request registers
        // an <x-...> alias for each of the 1,300 Heroicons that ship with Filament.
        'disabled' => true,

        'default' => 'icon',

    ],

];
