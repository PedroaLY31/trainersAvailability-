@extends(Auth::user()->tipo_user == 'formador' ? 'layouts.formador' : 'layouts.gestor')

@section('content')

    <link href='https://cdn.jsdelivr.net/npm/fullcalendar@6.1.8/index.global.min.css' rel='stylesheet' />
    <script src='https://cdn.jsdelivr.net/npm/fullcalendar@6.1.8/index.global.min.js'></script>

    <div class="d-flex justify-content-center m-2">
        <div class="text-center">
            <h2>Calendário de Disponibilidade</h2>
        </div>
    </div>

    @if(Auth::user()->tipo_user == 'formador')
    @elseif(Auth::user()->tipo_user == 'gestor')
        @php
            $formadorNome = DB::table('users')->where('id', $formadorId)->value('nome');
        @endphp
        <div class="d-flex justify-content-center m-2">
            <div class="text-center">
                <h4>Formador: <span class="formador-nome">{{ $formadorNome }}</span></h4>
            </div>
        </div>
    @endif

    <div class="d-flex justify-content-center mt-2">
        <div class="legend-container d-flex gap-3">

            <div class="legend-item d-flex align-items-center"
                 style="background-color: #66D393; color: white; padding: 0.3rem 0.7rem; border-radius: 5px; box-shadow: 0px 2px 4px rgba(0, 0, 0, 0.1); font-weight: bold;">
                Disponível
            </div>

            <div class="legend-item d-flex align-items-center"
                 style="background-color: #FE526A; color: white; padding: 0.3rem 0.7rem; border-radius: 5px; box-shadow: 0px 2px 4px rgba(0, 0, 0, 0.1); font-weight: bold;">
                Indisponível
            </div>

            <div class="legend-item d-flex align-items-center"
                 style="background-color: #71C7EC; color: white; padding: 0.3rem 0.7rem; border-radius: 5px; box-shadow: 0px 2px 4px rgba(0, 0, 0, 0.1); font-weight: bold;">
                Reservado
            </div>
        </div>
    </div>
    <a href="{{ url()->previous() }}" class="btn btn-secondary">Back</a>

    <div id="calendar"></div>

    @if(Auth::user()->tipo_user == 'formador')
    <button type="button" class="btn btn-danger mt-4" disabled>Sincronizar com o Google Calendar</button>
    @endif

    <script>
        document.addEventListener("DOMContentLoaded", function() {

            let calendarEl = document.getElementById('calendar');
            const endDate = "{{ $endDate->toDateString() }}";
            const userType = "{{ Auth::user()->tipo_user }}"; 

            let calendar = new FullCalendar.Calendar(calendarEl, {
                initialView: 'dayGridMonth',
                firstDay: 1,
                locale: 'pt',
                buttonText: {
                    today: 'Hoje', 
                },
                editable: false,
                selectable: true,
                events: @json($events),
                displayEventTime: false,
                contentHeight:600,
                validRange: {
                    start: new Date().toISOString().slice(0, 10),
                    end: endDate 
                },

                eventContent: function(arg) {
                    const block = arg.event.extendedProps.block;
                    let backgroundColor = arg.event.extendedProps.state === 'disponivel' ? 'bg-green' :
                        arg.event.extendedProps.state === 'indisponivel' ? 'bg-red' :
                            arg.event.extendedProps.state === 'reservado' ? 'bg-blue' : 'bg-white';
                    let innerHtml = `<div class="${backgroundColor}">${arg.event.title}</div>`;
                    return { html: innerHtml };
                },
                eventClick: function(info) {
                    
                    if (info.event.extendedProps.state === 'reservado' && userType === 'formador') {
                        alert("Este evento está reservado e não pode ser alterado.");
                        return;
                    }
                    toggleEventState(info.event);
                },
            });

            calendar.render();

            function toggleEventState(event) {
                let newState, newColor;

                if (userType === 'gestor') {
                    
                    if (event.extendedProps.state === 'disponivel') {
                        newState = 'reservado';
                        newColor = 'bg-blue';
                    } else if (event.extendedProps.state === 'reservado') {
                        newState = 'disponivel';
                        newColor = 'bg-green';
                    } else {
                        alert("Só pode alterar para 'reservado' um estado anteriormente marcado como 'disponível' pelo formador.");
                        return;
                    }
                } else if (userType === 'formador') {
                   
                    if (event.extendedProps.state === 'branco') {
                        newState = 'disponivel';
                        newColor = 'bg-green';
                    } else if (event.extendedProps.state === 'disponivel') {
                        newState = 'indisponivel';
                        newColor = 'bg-red';
                    } else {
                        newState = 'branco';
                        newColor = 'bg-white';
                    }
                }

                event.setProp('backgroundColor', newColor);
                event.setExtendedProp('state', newState);

                fetch('{{ route("calendar.updateStatus") }}', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json',
                        'X-CSRF-TOKEN': '{{ csrf_token() }}'
                    },
                    body: JSON.stringify({
                        id: event.id,
                        date: event.startStr.substring(0, 10),
                        block: event.extendedProps.block,
                        newState: newState,
                        formadorId: '{{ $formadorId }}'
                    })
                }).then(response => response.json()).then(data => {
                    if (data.status !== 'success') {
                        alert("Erro ao atualizar a disponibilidade.");
                    }
                });
            }
        });
    </script>

@endsection


