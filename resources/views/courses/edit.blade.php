@extends('layouts.gestor')

@section('content')

    <div class="d-flex justify-content-center m-2">
        <div class="text-center">
            <h2>Editar curso</h2>
        </div>
    </div>

    <form action="{{ route('courses.update', $course->id) }}" method="POST">
        @csrf
        @method('PUT')

        <div class="mb-3">
            <label class="form-label">ID do Curso:</label>
            <p>{{ $course->id }}</p>
        </div>

        <div class="mb-3">
            <label for="codigo" class="form-label">Código do Curso</label>
            <input type="text" name="codigo" class="form-control" value="{{ old('codigo', $course->codigo) }}" required>
        </div>

        <div class="mb-3">
            <label for="nome" class="form-label">Nome do Curso</label>
            <input type="text" name="nome" class="form-control" value="{{ old('nome', $course->nome) }}" required>
        </div>

        <div class="mb-3">
            <label for="localizacao" class="form-label">Localização</label>
            <select name="localizacao" class="form-control" required>
                <option value="" disabled>Escolha uma localização</option>
                @foreach ($localizacoes as $localizacao)
                    <option value="{{ $localizacao->id }}" {{ $localizacao->id == $course->localizacao ? 'selected' : '' }}>
                        {{ $localizacao->distrito }}
                    </option>
                @endforeach
            </select>
        </div>

        <div class="mb-3">
            <label for="area" class="form-label">Área do Curso</label>
            <select name="area" class="form-control" required>
                <option value="Development" {{ $course->area == 'Development' ? 'selected' : '' }}>Development</option>
                <option value="Design" {{ $course->area == 'Design' ? 'selected' : '' }}>Design</option>
                <option value="People" {{ $course->area == 'People' ? 'selected' : '' }}>People</option>
                <option value="Outro" {{ $course->area == 'Outro' ? 'selected' : '' }}>Outro</option>
            </select>
        </div>

        <div class="mb-3">
            <strong>UFCDs:</strong>
            <select id="ufcdSelect" name="ufcd_ids[]" class="form-control" multiple="multiple" required>
                @foreach ($ufcds as $ufcd)
                    <option value="{{ $ufcd->id }}"
                        {{ in_array($ufcd->id, $ufcdsSelecionados) ? 'selected' : '' }}>
                        {{ $ufcd->nome }}
                    </option>
                @endforeach
            </select>
        </div>

        <div class="mb-3">
            <label for="data_inicio" class="form-label">Data de Início</label>
            <input type="date" name="data_inicio" class="form-control" value="{{ old('data_inicio', $course->data_inicio) }}" required>
        </div>

        <div class="mb-3">
            <label for="data_fim" class="form-label">Data de Fim</label>
            <input type="date" name="data_fim" class="form-control" value="{{ old('data_fim', $course->data_fim) }}" required>
        </div>

        <button type="submit" class="btn btn-primary">Atualizar Curso</button>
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

    <a href="{{ route('courses.index') }}" class="btn btn-secondary mt-3">Voltar à Lista de Cursos</a>
@endsection
