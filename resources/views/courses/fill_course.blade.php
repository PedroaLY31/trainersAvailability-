@extends('layouts.gestor')
@section('content')

<div class="d-flex justify-content-center m-2">
    <div class="text-center">
        <h2>{{ $courses->nome }}</h2>
    </div>
</div>

<div class="mb-3">
        <strong>Código:</strong> {{ $courses->codigo }}
    </div>

    <div class="mb-3">
        <strong>Nome:</strong> {{ $courses->nome }}
    </div>

    <div class="mb-3">
        <strong>Data de Início:</strong> {{ $courses->data_inicio }}
    </div>

    <div class="mb-3">
        <strong>Data de Fim:</strong> {{ $courses->data_fim }}
    </div>

    <div class="mb-3">
        <strong>Verificar disponibilidades:</strong>
        <br>
        <br>
        <ul>
            @foreach ($courses->ufcds as $ufcd)
                <li>
                    <a href="{{ route('course.ufcd_fill', ['course' => $courses->id, 'ufcd' => $ufcd->id]) }}" class="btn btn-primary mb-2">{{ $ufcd->nome }}</a>
                </li>
            @endforeach
        </ul>
    </div>
    <a href="{{ route('courses.index') }}" class="btn btn-secondary">Voltar à Lista de Cursos</a>

@endsection
