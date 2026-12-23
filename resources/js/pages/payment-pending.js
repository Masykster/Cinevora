// Check the payment every five seconds while the page is visible.
const status = document.getElementById('statusMessage');

const timer = setInterval(async () => {
    if (document.hidden) return;

    try {
        const response = await fetch(status.dataset.statusUrl, { headers: { Accept: 'application/json' } });
        const { status: payment } = await response.json();

        if (payment === 'paid') {
            clearInterval(timer);
            status.replaceChildren(document.getElementById('paidTemplate').content.cloneNode(true));
            setTimeout(() => { window.location.href = status.dataset.invoiceUrl; }, 1500);
        } else if (payment === 'cancelled') {
            clearInterval(timer);
            window.location.href = '/';
        }
    } catch { /* offline for a moment, try again next time */ }
}, 5000);
