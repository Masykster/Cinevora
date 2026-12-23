// === Tabs ===
const tabs = document.querySelectorAll('[data-tab]');

function openTab(name) {
    tabs.forEach(tab => tab.classList.toggle('active', tab.dataset.tab === name));
    document.querySelectorAll('[data-pane]').forEach(pane => pane.classList.toggle('active', pane.dataset.pane === name));
}

tabs.forEach(tab => tab.addEventListener('click', () => openTab(tab.dataset.tab)));

// === Settings accordion, one section open at a time ===
const sections = document.querySelectorAll('.accordion-item');

sections.forEach(section => section.querySelector('.accordion-header').addEventListener('click', () => {
    sections.forEach(other => {
        const open = other === section && !other.querySelector('.accordion-body').classList.contains('open');
        other.querySelector('.accordion-body').classList.toggle('open', open);
        other.querySelector('.accordion-arrow').style.transform = open ? 'rotate(180deg)' : '';
    });
}));

// === Top up ===
const modal = document.getElementById('topUpModal');
const toggleModal = open => { modal.style.display = open ? 'flex' : 'none'; };

document.querySelector('[data-topup-open]').addEventListener('click', () => toggleModal(true));
modal.addEventListener('click', event => {
    if (event.target === modal || event.target.closest('[data-topup-close]')) toggleModal(false);

    const amount = event.target.closest('[data-amount]');
    if (amount) document.getElementById('topup_amount_input').value = amount.dataset.amount;
});

// === Deep links such as ?tab=balance ===
const requested = new URLSearchParams(window.location.search).get('tab');
if (requested === 'balance') toggleModal(true);
if (['history', 'settings'].includes(requested)) openTab(requested);
