// Shared by every public page. Module scripts run once the document is parsed.

// === City selector ===
document.addEventListener('click', event => {
    const city = event.target.closest('[data-city]');
    if (city) {
        selectCity(city.dataset.city);
        return;
    }

    // Opens the clicked pill and closes the rest, including after a click elsewhere.
    const clicked = event.target.closest('.location-pill');
    document.querySelectorAll('.location-pill').forEach(pill => {
        const open = pill === clicked && !pill.classList.contains('open');
        pill.classList.toggle('open', open);
        pill.querySelector('.city-dropdown').classList.toggle('show', open);
    });
});

function selectCity(city) {
    const days = city ? 30 : 0;
    document.cookie = `cinevora_city=${encodeURIComponent(city)};path=/;max-age=${days * 86400};SameSite=Lax`;
    window.location.reload();
}

// === Navbar background once the page scrolls ===
const navbar = document.getElementById('navbar');
const updateNavbar = () => navbar.classList.toggle('navbar-scrolled', window.scrollY > 10);
window.addEventListener('scroll', updateNavbar, { passive: true });
updateNavbar();

// === Skeleton until an image has loaded ===
document.querySelectorAll('.skeleton-img').forEach(img => {
    let wrapper = img.parentElement;

    // Posters fill their parent, so it becomes the skeleton. Other images get a wrapper.
    if (getComputedStyle(img).position !== 'absolute' && !wrapper.classList.contains('skeleton-img-wrapper')) {
        wrapper = document.createElement('div');
        wrapper.style.borderRadius = 'inherit';
        img.replaceWith(wrapper);
        wrapper.append(img);
    }
    wrapper.classList.add('skeleton-img-wrapper');

    const done = () => [img, wrapper].forEach(element => element.classList.add('loaded'));
    if (img.complete && img.naturalWidth > 0) {
        done();
    } else {
        img.addEventListener('load', done);
        img.addEventListener('error', done);
    }
});

// === Trailers ===
const trailerModal = document.getElementById('trailerModal');

function youTubeEmbedUrl(url) {
    const id = url.match(/(?:youtu\.be\/|[?&]v=|embed\/)([\w-]+)/)?.[1];
    if (id) return `https://www.youtube.com/embed/${id}?autoplay=1&rel=0`;

    return url.startsWith('https://') ? url : '';
}

function toggleTrailer(url) {
    trailerModal.querySelector('iframe').src = url ? youTubeEmbedUrl(url) : '';
    trailerModal.classList.toggle('active', Boolean(url));
    document.body.style.overflow = url ? 'hidden' : '';
}

document.addEventListener('click', event => {
    const trailer = event.target.closest('[data-trailer]');
    if (trailer) toggleTrailer(trailer.dataset.trailer);

    if (event.target === trailerModal || event.target.closest('.trailer-modal-close')) toggleTrailer(null);

    // These sit inside a card link, so keep the click from opening the movie page.
    const external = event.target.closest('[data-open-url]');
    if (external) {
        event.preventDefault();
        window.open(external.dataset.openUrl, '_blank', 'noopener');
    }
});

document.addEventListener('keydown', event => {
    if (event.key === 'Escape' && trailerModal?.classList.contains('active')) toggleTrailer(null);
});
