const form = document.getElementById('seatForm');

function update() {
    const seats = [];

    form.querySelectorAll('input[name="seat_ids[]"]:not(:disabled)').forEach(input => {
        const seat = input.nextElementSibling;
        seat.classList.toggle('seat-selected', input.checked);
        seat.classList.toggle('seat-available', !input.checked);
        if (input.checked) seats.push(seat.dataset);
    });

    const total = seats.reduce((sum, seat) => sum + Number(seat.price), 0);
    document.getElementById('selectedCount').textContent = seats.length;
    document.getElementById('selectedSeats').textContent = seats.map(seat => seat.code).join(', ') || 'Belum ada kursi dipilih';
    document.getElementById('totalPrice').textContent = `Rp ${total.toLocaleString('id-ID')}`;
    document.getElementById('submitBtn').disabled = seats.length === 0;
}

form.addEventListener('change', update);
// The browser restores checked seats after "back", so sync once on load as well.
update();
