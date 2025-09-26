@extends('layouts.formador')

@section('content')

<div class="d-flex justify-content-center m-2">
    <div class="text-center">
        <h2>UFCDs Disponíveis</h2>
    </div>
</div>

<form action="{{ route('ufcd.formador') }}" method="GET">
    <div class="row">
        <div class="class col-md-3">
            <input type="text" placeholder="Procurar UFCD" name="search" value="{{ request('search') }}" class="form-control">
        </div>
        <div class="class col-md-3">
            <select name="area" class="form-select">
                <option value="">Área de Formação</option>
                @foreach ($areas as $area)
                    <option value="{{ $area->id }}" {{ request('area') == $area->id ? 'selected' : '' }}>
                        {{ $area->nome }}
                    </option>
                @endforeach
            </select>
        </div>
        <div class="class col-md-3">
            <button type="submit" class="btn btn-info">Procurar</button>
        </div>
    </div>
</form>

<table class="table mt-4">
    <thead>
        <tr>
            <th scope="col" class="text-center" style="width: 20%;">Nome da UFCD</th>
            <th scope="col" class="text-center" style="width: 20%;">Área de Formação</th>
            <th scope="col" class="text-center" style="width: 10%;"></th>
            <th scope="col" class="text-center" style="width: 10%;">Ação</th>
        </tr>
    </thead>
    <tbody>
        @foreach ($ufcds as $ufcd)
            <tr>
                <td class="text-center">{{ $ufcd->nome }}</td>
                <td class="text-center">{{ $ufcd->area_name }}</td>
                <td></td>
                <td class="text-center">
                    @if (!$ufcdsFormador->contains($ufcd->id))
                        <form method="POST" action="{{ route('ufcd.addToFormador') }}">
                            @csrf
                            <input type="hidden" name="ufcd_id" value="{{ $ufcd->id }}">
                            <button type="submit" class="btn btn-success">Adicionar</button>
                        </form>
                    @else
                        <span class="text-muted">Adicionado</span>
                    @endif
                </td>
            </tr>
        @endforeach
    </tbody>
</table>

@endsection
