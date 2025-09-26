@extends('layouts.gestor')
@section('content')
<form action="">
    <div class="row">
        <div class="class col-md-3">
            <input type="text" placeholder="Search" name="search">
        </div>
        <div class="class col-md-3">
            <button type="submit" class="btn btn-info">Procurar</button>
        </div>
        <div class="class col-md-3">
            <select name="estado" class="form-select">
                <option value="">Estado</option>
                <option value="ativo">Ativo</option>
                <option value="inativo">Inativo</option>
            </select>
        </div>
        <div>

        </div>
    </div>
</form>
<table class="table mt-2">
    <thead>
        <tr>
            <th scope="col">#</th>
            <th scope="col">Nome</th>
            <th scope="col">Email</th>
            <th scope="col">Tipo</th>
            <th scope="col">Estado</th>
            <th></th>
        </tr>
    </thead>
    <tbody>
        @foreach ($users as $user)
            <tr>
                <th scope="row">{{ $user->id }}</th>
                <td>{{ $user->nome }}</td>
                <td>{{ $user->email }}</td>
                <td>{{ $user->tipo_user }}</td>
                <td>{{ $user->estado }}</td>
                <td><a href="{{ route('user.view', $user->id) }}" class="btn btn-info">Ver/editar</a></td>
            </tr>
        @endforeach
    </tbody>
</table>

@endsection
