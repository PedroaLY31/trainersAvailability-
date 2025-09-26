@extends('layouts.gestor')

@section('content')

<div aria-live="polite" aria-atomic="true" class="position-relative">
    <div class="toast-container position-absolute top-0 end-0 p-3">
        @if(session('message'))
            <div class="toast" role="alert" aria-live="assertive" aria-atomic="true" id="messageToast">
                <div class="toast-header">
                    <strong class="me-auto">Notificação</strong>
                    <button type="button" class="btn-close" data-bs-dismiss="toast" aria-label="Close"></button>
                </div>
                <div class="toast-body">
                    {{ session('message') }}
                </div>
            </div>
        @endif
    </div>
</div>

<div class="d-flex justify-content-center m-2">
    <div class="text-center">
        <h2>Lista de Formadores</h2>
    </div>
</div>

<form action="" style="display: flex; align-items: center; gap: 20px;">
        <div class="class col-md-2">
            <input type="text" placeholder="Procurar por nome" name="search" class="form-control">
        </div>
        <div class="class col-md-1">
            <select name="estado" class="form-select">
                <option value="">Estado</option>
                <option value="ativo">Ativo</option>
                <option value="inativo">Inativo</option>
            </select>
        </div>
        <div>
            <button type="submit" class="btn btn-info">Procurar</button>
        </div>
        <div style="margin-left: auto;">
            <a href="{{ route('userFormador.add') }}" class="btn btn-info">Adicionar Formador</a>
        </div>
</form>

<table class="table mt-4">
    <thead>
        <tr>
            <th scope="col" class="text-center" style="width: 15%;">Nome</th>
            <th scope="col" class="text-center" style="width: 15%;">Email</th>
            <th scope="col" class="text-center" style="width: 15%;">Tipo</th>
            <th scope="col" class="text-center" style="width: 15%;">Estado</th>
            <th></th>
            <th scope="col" class="text-center" style="width: 20%;">Ações</th>
        </tr>
    </thead>
    <tbody>
        @foreach ($users as $user)
            <tr>
                <td class="text-center">{{ $user->nome }}</td>
                <td class="text-center">{{ $user->email }}</td>
                <td class="text-center">{{ $user->tipo_user }}</td>
                <td class="text-center">{{ $user->estado }}</td>
                <td></td>
                <td class="text-center">
                    <div style="display: flex; gap: 5px; justify-content: flex-end;">
                        <a href="{{ route('user.view', $user->id) }}" class="btn btn-info">Ver/editar</a>
                        <a href="{{ route('calendar.show', ['formadorId' => $user->id]) }}" class="btn calendar-btn">Ver Calendário</a>
                    </div>
                </td>

            </tr>
        @endforeach
    </tbody>
</table>

@endsection

@section('scripts')
<script>
    // Show toast if there's a message
    window.onload = function() {
        const messageToast = document.getElementById('messageToast');
        if (messageToast) {
            const toast = new bootstrap.Toast(messageToast);
            toast.show(); // Show the toast
        }
    };
</script>
@endsection
