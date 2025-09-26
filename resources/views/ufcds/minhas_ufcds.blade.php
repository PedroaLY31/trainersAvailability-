@extends('layouts.formador')

@section('content')

<div class="d-flex justify-content-center m-2">
    <div class="text-center">
        <h2>As minhas UFCDs</h2>
    </div>
</div>

<div style="margin-left: auto">
    <a href="{{ route('ufcd.formador') }}" class="btn btn-primary">Adicionar UFCD</a>
</div>

@if($ufcds->isEmpty())
    <p class="mt-4">Ainda não tem UFCDs adicionadas</p>
@else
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
                        <a href="{{ route('ufcd.remover', $ufcd->id) }}" class="btn btn-danger">Remover</a>
                    </td>
                </tr>
            @endforeach
        </tbody>
    </table>
@endif

@endsection
