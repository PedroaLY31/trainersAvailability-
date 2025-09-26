@extends('layouts.gestor')

@section('content')
<div class="d-flex justify-content-center m-2">
    <div class="text-center">
        <h2>Criação de novo curso</h2>
    </div>
</div>

<form action="{{ route('courses.store') }}" method="POST">
    @csrf

    <div class="mb-3">
        <label for="codigo" class="form-label">Código do Curso</label>
        <input type="text" name="codigo" class="form-control" required>
    </div>

    <div class="mb-3">
        <label for="nome" class="form-label">Nome do Curso</label>
        <input type="text" name="nome" class="form-control" required>
    </div>

    <div class="mb-3">
        <label for="nr_horas" class="form-label">Número de Horas</label>
        <input type="number" name="nr_horas" class="form-control" min="1" step="1">
    </div>

    <div class="mb-3">
        <label for="localizacao" class="form-label">Localização</label>
        <select name="localizacao" class="form-control" required>
            <option value="" selected disabled>Escolha uma localização</option>
            @foreach ($locations as $location)
            <option value="{{ $location->id }}">{{ $location->distrito }}</option>
            @endforeach
        </select>
    </div>

    <div class="mb-3">
        <label for="area" class="form-label">Área do Curso</label>
        <select name="area" class="form-control" required>
            <option value="" selected disabled>Escolha uma área</option>
            <option value="Development">Development</option>
            <option value="Design">Design</option>
            <option value="People">People</option>
            <option value="Outro">Outro</option>
        </select>
    </div>

    <div class="mb-3">
        <strong>UFCDs:</strong>
        <select id="ufcdSelect" name="ufcd_ids[]" class="form-control" multiple="multiple" required>
            @foreach ($ufcds as $ufcd)
                <option value="{{ $ufcd->id }}">{{ $ufcd->nome }}</option>
            @endforeach
        </select>
    </div>

    <div class="mb-3">
        <label for="data_inicio" class="form-label">Data de Início</label>
        <input type="date" name="data_inicio" class="form-control" required>
    </div>

    <div class="mb-3">
        <label for="data_fim" class="form-label">Data de Fim</label>
        <input type="date" name="data_fim" class="form-control" required>
    </div>

    <button type="submit" class="btn btn-primary">Criar Curso</button>
</form>

<link href="https://cdnjs.cloudflare.com/ajax/libs/select2/4.0.13/css/select2.min.css" rel="stylesheet" />
<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/select2/4.0.13/js/select2.min.js"></script>

<script>
    $(document).ready(function() {
        $('#ufcdSelect').select2({
            placeholder: "Selecione UFCDs",
            allowClear: true
        });
    });
</script>

@endsection

