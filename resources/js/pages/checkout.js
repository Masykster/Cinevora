// === Add food & drinks ===
const modal = document.getElementById('fnbModal');
const form = document.getElementById('fnbForm');
const submit = document.getElementById('fnbSubmitBtn');
const quantities = [...form.querySelectorAll('input[name$="[quantity]"]')];
const rupiah = amount => `Rp ${amount.toLocaleString('id-ID')}`;

form.addEventListener('click', event => {
    const button = event.target.closest('[data-qty]');
    if (!button) return;

    const card = button.closest('.cafe-card');
    const input = card.querySelector('input[name$="[quantity]"]');
    input.value = Math.min(10, Math.max(0, Number(input.value) + Number(button.dataset.qty)));
    card.querySelector('.qty-display').textContent = input.value;

    const added = quantities.reduce((sum, { value, dataset }) => sum + value * dataset.price, 0);
    const total = Number(document.getElementById('modalCurrentTotal').dataset.value) + added;
    document.getElementById('modalFnbTotal').textContent = rupiah(added);
    submit.disabled = added === 0;
    submit.textContent = added ? `Tambahkan ke Pesanan (Total: ${rupiah(total)})` : 'Tambahkan ke Pesanan';
});

// Only chosen products are sent; the rest stay disabled.
form.addEventListener('submit', () => {
    quantities.filter(input => input.value > 0).forEach(input => {
        input.disabled = false;
        input.parentElement.querySelector('input[name$="[product_id]"]').disabled = false;
    });
});

modal.addEventListener('click', event => {
    if (event.target === modal) modal.style.display = 'none';
});

// === Time left ===
const countdown = document.getElementById('countdown');

if (countdown) {
    const deadline = Date.now() + countdown.dataset.seconds * 1000;

    const timer = setInterval(() => {
        const left = Math.round((deadline - Date.now()) / 1000);

        if (left <= 0) {
            clearInterval(timer);
            countdown.textContent = 'Kedaluwarsa';
            alert('Waktu pembayaran telah habis. Transaksi dibatalkan.');
            window.location.reload();
            return;
        }

        countdown.textContent = [Math.floor(left / 60), left % 60].map(part => String(part).padStart(2, '0')).join(':');
    }, 1000);
}
