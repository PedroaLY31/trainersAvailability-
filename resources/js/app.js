import './bootstrap';

import { Calendar } from '@fullcalendar/core';
import dayGridPlugin from '@fullcalendar/daygrid';
import interactionPlugin from '@fullcalendar/interaction';

// Função para inicializar o FullCalendar, acessível em qualquer página
window.initFullCalendar = function (elementId, options) {
    const calendarEl = document.getElementById(elementId);
    if (calendarEl) {
        const calendar = new Calendar(calendarEl, {
            plugins: [dayGridPlugin, interactionPlugin],
            ...options, // Permite passar configurações específicas da blade
        });
        calendar.render();
        return calendar;
    }
};
