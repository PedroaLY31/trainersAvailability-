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
        <h2>Lista de Localizações</h2>
    </div>
</div>

<form action="" style="display: flex; align-items: center; gap: 20px;">
        <div class="class col-md-2">
            <input type="text" placeholder="Procurar" name="search" class="form-control">
        </div>
        <div>
            <button type="submit" class="btn btn-info">Procurar</button>
        </div>
        <div style="margin-left: auto;">
            <a href="{{ route('locations.create') }}" class="btn btn-info">Adicionar Localizações</a>
        </div>
</form>

<table class="table mt-4">
    <thead>
        <tr>
            <th scope="col" class="text-center" style="width: 30%;">Localizações</th>
            <th scope="col" class="text-center" style="width: 50%;"></th>
            <th scope="col" class="text-center" style="width: 10%;">Ações</th>
        </tr>
    </thead>
    <tbody>
        @foreach ($locations as $location)
            <tr>
                <td class="text-center">{{ $location->distrito }}</td>
                <td class="text-center"></td>
                <td class="text-center">
                    <a href="{{ route('locations.edit', $location->id) }}" class="btn btn-info">Ver/editar</a>
                </td>
            </tr>
        @endforeach
    </tbody>
</table>

@endsection
