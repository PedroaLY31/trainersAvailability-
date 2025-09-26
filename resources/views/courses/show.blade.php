@extends('layouts.gestor')

@section('content')
<div class="d-flex justify-content-center m-2">
        <div class="text-center">
            <h2>Detalhes do curso</h2>
        </div>
    </div>

    <div class="mb-3">
        <strong>Código:</strong> {{ $course->codigo }}
    </div>

    <div class="mb-3">
        <strong>Nome:</strong> {{ $course->nome }}
    </div>

    <div class="mb-3">
        <strong>Localização:</strong> {{ $localizacao->distrito ?? 'Localização não encontrada.' }}
    </div>

    <div class="mb-3">
        <strong>Área:</strong> {{ $course->area }}
    </div>

    <div class="mb-3">
        <strong>UFCD´s:</strong>
        <ul>
            @foreach ($ufcds as $ufcd)
                <li>{{ $ufcd->nome }}</li>
            @endforeach
        </ul>
    </div>

    <div class="mb-3">
        <strong>Horas:</strong> {{ $course->nr_horas }}h
    </div>

    <div class="mb-3">
        <strong>Data de Início:</strong> {{ $course->data_inicio }}
    </div>

    <div class="mb-3">
        <strong>Data de Fim:</strong> {{ $course->data_fim }}
    </div>

    <a href="{{ route('courses.index') }}" class="btn btn-secondary">Voltar à Lista de Cursos</a>
    <a href="{{ route('courses.edit', $course->id) }}" class="btn btn-warning">Editar Curso</a>
@endsection
