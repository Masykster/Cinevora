// Save the ticket as an image. The renderer is only downloaded when someone asks for it.
const button = document.getElementById('downloadBtn');

button.addEventListener('click', async () => {
    button.disabled = true;
    button.classList.add('is-busy');

    try {
        const { default: html2canvas } = await import('html2canvas');
        const canvas = await html2canvas(document.getElementById('eTicketCard'), {
            scale: 2,
            useCORS: true,
            backgroundColor: null,
            logging: false,
        });

        const link = document.createElement('a');
        link.download = button.dataset.filename;
        link.href = canvas.toDataURL('image/png');
        link.click();
    } catch {
        alert('Gagal menyimpan tiket. Coba screenshot manual.');
    }

    button.disabled = false;
    button.classList.remove('is-busy');
});
