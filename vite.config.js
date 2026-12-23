import { readdirSync } from 'node:fs';
import { defineConfig } from 'vite';
import laravel from 'laravel-vite-plugin';
import tailwindcss from '@tailwindcss/vite';

// Every file in a pages folder is loaded by the view it is named after.
const pages = ['resources/css/pages', 'resources/js/pages'].flatMap(dir => readdirSync(dir).map(file => `${dir}/${file}`));

export default defineConfig({
    plugins: [
        laravel({
            input: ['resources/css/app.css', 'resources/css/cafe.css', 'resources/js/app.js', ...pages],
            refresh: true,
        }),
        tailwindcss(),
    ],
    server: {
        watch: {
            ignored: ['**/storage/framework/views/**'],
        },
    },
});
