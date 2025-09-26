@extends('layouts.gestor')
@section('content')

<div class="d-flex justify-content-center m-2">
    <div class="text-center">
        <h2>Lista de Cursos</h2>
    </div>
</div>

<form action="" style="display: flex; align-items: center; gap: 20px;">
    <div>
        <input type="text" placeholder="Código do curso" name="search" class="form-control">
    </div>
    <div>
        <select name="estado" class="form-select">
            <option value="">Estado</option>
            <option value="emcurso">Em curso</option>
            <option value="programado">Programado</option>
            <option value="concluido">Concluido</option>
        </select>
    </div>
    <div>
        <select name="user_id" class="form-select">
            <option value="">Todos os Usuários</option>
            @foreach($users as $user)
                <option value="{{ $user->id }}">{{ $user->nome }} - {{ $user->tipo_user }}</option>
            @endforeach
        </select>
    </div>
    <div>
        <button type="submit" class="btn btn-info">Procurar</button>
    </div>
    <div style="margin-left: auto;">
        <a href="{{ route('courses.create') }}" class="btn btn-info">Criar novo curso</a>
    </div>
</form>

<table class="table mt-4">
    <thead>
        <tr>
            <th scope="col" class="text-center" style="width: 10%;">Código</th>
            <th scope="col" class="text-center" style="width: 10%;">Nome</th>
            <th scope="col" class="text-center" style="width: 10%;">Localização</th>
            <th scope="col" class="text-center" style="width: 10%;">Área</th>
            <th scope="col" class="text-center" style="width: 10%;">Data de Início</th>
            <th scope="col" class="text-center" style="width: 10%;">Data de Fim</th>
            <th scope="col" class="text-center" style="width: 10%;">Ações</th>
        </tr>
    </thead>
    <tbody>
        @foreach ($courses as $course)
        <tr>
            <td class="text-center">{{ $course->codigo }}</td>
            <td class="text-center">{{ $course->nome }}</td>
            <td class="text-center">{{ $course->localizacao_nome }}</td>
            <td class="text-center">{{ $course->area }}</td>
            <td class="text-center">{{ $course->data_inicio }}</td>
            <td class="text-center">{{ $course->data_fim }}</td>
            <td class="text-end">
                <div style="display: flex; gap: 5px; justify-content: flex-end;">
                    <a href="{{ route('courses.show', $course->id) }}" class="btn btn-info">Ver</a>
                    <a href="{{ route('courses.edit', $course->id) }}" class="btn btn-warning">Editar</a>
                    <a href="{{ route('courses.fill', $course->id) }}" class="btn btn-success">Ver disponibilidades</a>
                    <form action="{{ route('courses.destroy', $course->id) }}" method="POST" style="display: inline;">
                        @csrf
                        @method('DELETE')
                        <button type="submit" class="btn btn-danger">Eliminar</button>
                    </form>
                </div>
            </td>
        </tr>
        @endforeach
    </tbody>
</table>



@endsection
