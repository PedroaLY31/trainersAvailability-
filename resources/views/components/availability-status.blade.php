@switch($status)
    @case("disponivel")
        Disponível
        @if($role == "gestor")
            <button class="btn btn-primary">Reservar</button>
        @endif
    @break

    @case("indisponivel")
        Indisponível
    @break

    @case("branco")
        ---
    @break

    @case("reservado")
        Reservado
        <button class="btn btn-danger">Cancelar</button>
    @break
@endswitch
