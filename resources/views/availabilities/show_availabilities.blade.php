@php

    function has_role($role_name) {
        return Auth::check() && Auth::user()->tipo_user == $role_name;
    }

@endphp

@extends('layouts.formador')



@section('content')

    <h3>Lista de Disponibilidades</h3>

    <table class="table">
        <thead>
        <tr>
            <th>Data</th>
            @if(!has_role("formador"))
            <th>Formador</th>
            @endif
            <th>Bloco da Manhã</th>
            <th>Bloco da Tarde</th>
            <th>Ações</th>
        </tr>
        </thead>
        <tbody>
        @foreach ($availabilities as $availability)
            <tr>
                <td>{{ $availability->dia }}</td>

                @if(!has_role("formador"))
                <td>{{ $availability->nome_formador }}</td>
                @endif

                <td><x-availability-status :status="$availability->manha" :role="Auth::user()->tipo_user" /></td>
                <td><x-availability-status :status="$availability->tarde" :role="Auth::user()->tipo_user" /></td>
                <td>
                    <a href="{{ route('availabilities.view', ['id' => $availability->id]) }}" class="btn btn-primary">Ver Detalhes</a>
                    @if(Auth::user()->tipo_user == 'formador' && $availability->user_id == Auth::id())
                        <a href="{{ route('availabilities.edit', ['id' => $availability->id]) }}" class="btn btn-warning">Editar</a>
                        <form action="{{ route('availabilities.delete', ['id' => $availability->id]) }}" method="POST" style="display:inline;">
                            @csrf
                            @method('DELETE')
                            <button type="submit" class="btn btn-danger">Apagar</button>
                        </form>
                    @endif
                </td>
            </tr>
        @endforeach
        </tbody>
    </table>

    @if(has_role('formador'))
        <a href="{{ route('availabilities.create') }}" class="btn btn-secondary">Adicionar Disponibilidade</a>
    @endif

@endsection
