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
        <h2>Lista de UFCDs</h2>
    </div>
</div>

<form action="{{ route('ufcd.show') }}" method="GET" style="display: flex; align-items: center; gap: 10px;">
    <div style="display: flex; gap: 10px;">
        <input type="text" placeholder="Procurar UFCD" name="search" value="{{ request('search') }}" class="form-control">
        <select name="area" class="form-select" style="width: 250px;">
            <option value="">Área de Formação</option>
            @foreach ($areas as $area)
                <option value="{{ $area->id }}" {{ request('area') == $area->id ? 'selected' : '' }}>
                    {{ $area->nome }}
                </option>
            @endforeach
        </select>
        <button type="submit" class="btn btn-info">Procurar</button>
    </div>
    <div style="margin-left: auto;">
        <a href="{{ route('ufcd.add') }}" class="btn btn-info me-2">Adicionar UFCD</a>
        <a href="{{ route('areas.create') }}" class="btn btn-info">Adicionar Área</a>
    </div>
</form>

<table class="table mt-4">
    <thead>
        <tr>
            <th scope="col" class="text-center" style="width: 20%;">Nome</th>
            <th scope="col" class="text-center" style="width: 20%;">Área de Formação</th>
            <th scope="col" class="text-center" style="width: 10%;"></th>
            <th scope="col" class="text-center" style="width: 10%;">Ações</th>
        </tr>
    </thead>
    <tbody>
        @foreach ($ufcds as $ufcd)
            <tr>
                <td class="text-center">{{ $ufcd->nome }}</td>
                <td class="text-center">{{ $ufcd->area_name }}</td>
                <td></td>
                <td class="text-center">
                    <a href="{{ route('ufcd.view', $ufcd->id) }}" class="btn btn-info">Ver/editar</a>
                </td>
            </tr>
        @endforeach
    </tbody>
</table>




@endsection
