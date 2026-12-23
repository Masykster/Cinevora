const STORAGE_KEY = 'cinevora_cafe_cart';
const MAX_PER_ITEM = 10;

const container = document.getElementById('cartItemsContainer');
const itemTemplate = document.getElementById('cartItemTemplate');
const floatingButton = document.getElementById('floatingCartBtn');
const checkoutButton = document.getElementById('checkoutBtn');
const rupiah = amount => `Rp ${amount.toLocaleString('id-ID')}`;

let cart = JSON.parse(localStorage.getItem(STORAGE_KEY)) || {};

// === Menu filter ===
document.querySelectorAll('.filter-pill').forEach((pill, _, pills) => pill.addEventListener('click', () => {
    pills.forEach(other => other.classList.toggle('active', other === pill));
    document.querySelectorAll('.category-section').forEach(section => {
        section.style.display = ['all', section.dataset.categorySlug].includes(pill.dataset.slug) ? 'block' : 'none';
    });
}));

// === Cart ===
document.addEventListener('click', event => {
    const add = event.target.closest('[data-add-to-cart]')?.dataset;
    if (add) {
        cart[add.addToCart] ??= { id: Number(add.addToCart), name: add.name, price: Number(add.price), icon: add.icon, quantity: 0 };
        changeQuantity(add.addToCart, 1);

        floatingButton.style.transform = 'scale(1.2)';
        setTimeout(() => { floatingButton.style.transform = ''; }, 200);
    }

    if (event.target.closest('[data-cart-toggle]')) document.body.classList.toggle('cart-open');
});

function changeQuantity(id, delta) {
    cart[id].quantity = Math.min(MAX_PER_ITEM, cart[id].quantity + delta);
    if (cart[id].quantity <= 0) delete cart[id];

    localStorage.setItem(STORAGE_KEY, JSON.stringify(cart));
    render();
}

// Names and icons come from the database and localStorage, so they are only ever set as text.
function render() {
    const items = Object.entries(cart);
    const total = items.reduce((sum, [, item]) => sum + item.price * item.quantity, 0);

    container.replaceChildren(...items.map(([id, item]) => {
        const row = itemTemplate.content.cloneNode(true);
        const slots = { icon: item.icon, name: item.name, price: rupiah(item.price), quantity: item.quantity };
        for (const [slot, value] of Object.entries(slots)) {
            row.querySelector(`[data-slot="${slot}"]`).textContent = value;
        }
        row.querySelectorAll('[data-qty]').forEach(button => button.addEventListener('click', () => changeQuantity(id, Number(button.dataset.qty))));

        return row;
    }));
    if (!items.length) container.append(document.getElementById('cartEmptyTemplate').content.cloneNode(true));

    floatingButton.style.display = items.length ? 'flex' : 'none';
    checkoutButton.disabled = !items.length;
    document.getElementById('cartTotal').textContent = rupiah(total);
    document.getElementById('cartCountBadge').textContent = items.reduce((sum, [, item]) => sum + item.quantity, 0);
}

// === Checkout ===
checkoutButton.addEventListener('click', async () => {
    const cinemaId = document.getElementById('cinemaSelect').value;

    if (!cinemaId) {
        alert('Silakan pilih lokasi pengambilan (Bioskop) terlebih dahulu.');
        return;
    }

    if (checkoutButton.dataset.loginUrl) {
        alert('Anda harus login terlebih dahulu untuk memesan.');
        window.location.href = checkoutButton.dataset.loginUrl;
        return;
    }

    checkoutButton.disabled = true;
    checkoutButton.classList.add('is-busy');

    try {
        const response = await fetch(checkoutButton.dataset.url, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
                'X-CSRF-TOKEN': document.querySelector('meta[name="csrf-token"]').content,
                Accept: 'application/json',
            },
            body: JSON.stringify({
                cinema_id: cinemaId,
                items: Object.values(cart).map(({ id, quantity }) => ({ product_id: id, quantity })),
            }),
        });
        const data = await response.json();

        if (response.ok && data.success) {
            localStorage.removeItem(STORAGE_KEY);
            window.location.href = data.redirect_url;
            return;
        }

        alert(`Gagal: ${data.message || 'Terjadi kesalahan saat memproses pesanan.'}`);
    } catch {
        alert('Gagal terhubung ke server.');
    }

    checkoutButton.disabled = false;
    checkoutButton.classList.remove('is-busy');
});

render();
