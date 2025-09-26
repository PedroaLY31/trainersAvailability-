@extends('layouts.formador')

@section('content')
    <h1>{{ isset($availability) ? 'Editar Disponibilidade' : 'Criar Nova Disponibilidade' }}</h1>

    <form method="POST" action="{{ isset($availability) ? route('availabilities.update', $availability->id) : route('availabilities.store') }}">
        @csrf
        @if(isset($availability))
            @method('PUT')
        @endif

        <div class="mb-3">
            <label for="dia" class="form-label">Data</label>
            <input type="date" name="dia" class="form-control" value="{{ old('dia', $availability->dia ?? '') }}" required>
            @error('dia')
            <div class="alert alert-danger">Data inválida</div>
            @enderror
        </div>

        <div class="mb-3">
            <label class="form-label">Disponibilidade de Manhã</label>
            <select name="manha" class="form-control" required>
                <option value="branco" {{ (old('manha', $availability->manha ?? 'branco') == 'branco') ? 'selected' : '' }}>Sem Informação</option>
                <option value="disponivel" {{ (old('manha', $availability->manha ?? '') == 'disponivel') ? 'selected' : '' }}>Disponível</option>
                <option value="indisponivel" {{ (old('manha', $availability->manha ?? '') == 'indisponivel') ? 'selected' : '' }}>Indisponível</option>
            </select>
            @error('manha')
            <div class="alert alert-danger">Erro ao selecionar o bloco da manhã</div>
            @enderror
        </div>

        <div class="mb-3">
            <label class="form-label">Disponibilidade de Tarde</label>
            <select name="tarde" class="form-control" required>
                <option value="branco" {{ (old('tarde', $availability->tarde ?? 'branco') == 'branco') ? 'selected' : '' }}>Sem Informação</option>
                <option value="disponivel" {{ (old('tarde', $availability->tarde ?? '') == 'disponivel') ? 'selected' : '' }}>Disponível</option>
                <option value="indisponivel" {{ (old('tarde', $availability->tarde ?? '') == 'indisponivel') ? 'selected' : '' }}>Indisponível</option>
            </select>
            @error('tarde')
            <div class="alert alert-danger">Erro ao selecionar o bloco da tarde</div>
            @enderror
        </div>

        <button type="submit" class="btn btn-primary">{{ isset($availability) ? 'Atualizar Disponibilidade' : 'Guardar Disponibilidade' }}</button>
        <a href="{{ route('availabilities.all') }}" class="btn btn-secondary">Cancelar</a>
    </form>

@endsection
