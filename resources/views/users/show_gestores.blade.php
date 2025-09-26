@extends('layouts.gestor')
@section('content')

<div class="d-flex justify-content-center m-2">
    <div class="text-center">
        <h2>Lista de Gestores de Formação</h2>
    </div>
</div>

<form action=""style="display: flex; align-items: center; gap: 20px;">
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
        <div class="class col-md-3">
            <button type="submit" class="btn btn-info">Procurar</button>
        </div>
        <div style="margin-left: auto;">
            <a href="{{ route('userGestor.add') }}" class="btn btn-info">Adicionar Gestor</a>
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
            <th scope="col" class="text-center" style="width: 15%;">Ações</th>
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
                    <a href="{{ route('user.view', $user->id) }}" class="btn btn-info">Ver/editar</a>
                </td>
            </tr>
        @endforeach
    </tbody>
</table>

@endsection
