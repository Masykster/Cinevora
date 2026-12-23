// === Hero slider ===
const slides = document.querySelector('.hero-slides-container');

if (slides) {
    const dots = [...document.querySelectorAll('.hero-dot')];
    let current = 0;
    let timer;

    const show = index => {
        current = (index + dots.length) % dots.length;
        slides.style.transform = `translateX(-${current * 100}%)`;
        dots.forEach((dot, i) => dot.classList.toggle('active', i === current));

        clearInterval(timer);
        timer = setInterval(() => show(current + 1), 7000);
    };

    dots.forEach((dot, i) => dot.addEventListener('click', () => show(i)));
    document.querySelector('.hero-arrow.prev').addEventListener('click', () => show(current - 1));
    document.querySelector('.hero-arrow.next').addEventListener('click', () => show(current + 1));
    show(0);
}

// === Promo carousel ===
const track = document.querySelector('.promo-carousel-track');

if (track) {
    const arrows = [...document.querySelectorAll('.promo-carousel-arrow')];
    const visible = () => (window.innerWidth >= 1024 ? 3 : window.innerWidth >= 640 ? 2 : 1);
    let current = 0;
    let timer;

    const show = index => {
        const last = Math.max(0, track.children.length - visible());
        current = index > last ? 0 : index < 0 ? last : index;
        track.style.transform = `translateX(calc(-${current} * (100% + 1.5rem) / ${visible()}))`;
        arrows.forEach(arrow => { arrow.hidden = last === 0; });
    };
    const stop = () => clearInterval(timer);
    const start = () => {
        stop();
        timer = setInterval(() => show(current + 1), 5000);
    };

    arrows.forEach(arrow => arrow.addEventListener('click', () => {
        show(current + (arrow.classList.contains('prev') ? -1 : 1));
        start();
    }));
    track.parentElement.addEventListener('mouseenter', stop);
    track.parentElement.addEventListener('mouseleave', start);
    window.addEventListener('resize', () => show(current));
    show(0);
    start();
}
