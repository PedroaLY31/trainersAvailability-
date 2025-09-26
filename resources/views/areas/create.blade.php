@extends('layouts.gestor')

@section('content')

<div class="d-flex justify-content-center m-2">
    <div class="text-center">
        <h2>{{ isset($area) ? 'Editar Área de formação' : 'Adicionar Área de formação' }}</h2>
    </div>
</div>

<form method="POST" action="{{ route('areas.store') }}">
    @csrf

    <div class="mb-3">
        <label for="exampleInputEmail1" class="form-label">Nome</label>
        <input type="text" name="nome" class="form-control" required>

        @error('nome')
            Nome Inválido!
        @enderror

    </div>

    <button type="submit" class="btn btn-primary" >Adicionar</button>

</form>

@endsection
