// Date tabs show the schedules of one day at a time.
const tabs = document.querySelectorAll('.date-tab');

tabs.forEach(tab => tab.addEventListener('click', () => {
    tabs.forEach(other => {
        other.classList.toggle('date-tab-active', other === tab);
        other.classList.toggle('date-tab-inactive', other !== tab);
    });
    document.querySelectorAll('.schedule-slot').forEach(slot => {
        slot.style.display = slot.dataset.date === tab.dataset.date ? '' : 'none';
    });
}));
