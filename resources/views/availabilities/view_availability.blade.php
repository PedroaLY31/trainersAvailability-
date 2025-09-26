@extends('layouts.formador')

@section('content')
    <h1>Olá, aqui vai poder agendar uma nova disponibilidade!</h1>

    <form method="POST" action="{{ route('availabilities.store') }}">
        @csrf
        <div class="mb-3">
            <label for="date" class="form-label">Data</label>
            <input type="date" name="date" class="form-control" value="{{ old('date') }}" required>
            @error('date')
            <div class="alert alert-danger">Data inválida</div>
            @enderror
        </div>

        <div class="mb-3">
            <label for="manha" class="form-label">Disponível de Manhã</label>
            <input type="checkbox" name="manha" value="1">
            @error('manha')
            <div class="alert alert-danger">Erro ao selecionar o bloco da manhã</div>
            @enderror
        </div>

        <div class="mb-3">
            <label for="tarde" class="form-label">Disponível de Tarde</label>
            <input type="checkbox" name="tarde" value="1">
            @error('tarde')
            <div class="alert alert-danger">Erro ao selecionar o bloco da tarde</div>
            @enderror
        </div>


        <div class="mb-3">
            <label for="status" class="form-label">Estado</label>
            <select name="status" class="form-control" required>
                <option value="disponivel">Disponível</option>
                <option value="indisponivel">Indisponível</option>
                <option value="reservado">Reservado</option>
            </select>
            @error('status')
            <div class="alert alert-danger">Estado inválido</div>
            @enderror
        </div>

        <button type="submit" class="btn btn-primary">Guardar Disponibilidade</button>
        <a href="{{ route('availabilities.all') }}" class="btn btn-secondary">Cancelar</a>
    </form>
@endsection
