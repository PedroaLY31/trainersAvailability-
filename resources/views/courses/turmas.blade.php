@extends('layouts.formador')

@section('content')

    <div class="d-flex justify-content-center m-2">
        <div class="text-center">
            <h2>As minhas turmas</h2>
        </div>
    </div>

    @if ($turmas->isEmpty())
        <p>Não estás alocado a nenhuma turma no momento.</p>
    @else
        <table class="table">
            <thead>
            <tr>
                <th>ID do Curso</th>
                <th>Nome da UFCD</th>
                <th>Data de Início</th>
                <th>Data de Fim</th>
                <th>Número de Horas</th>
            </tr>
            </thead>
            <tbody>
            @foreach ($turmas as $turma)
                <tr>
                    <td>{{ $turma->course_id }}</td>
                    <td>{{ $turma->ufcd_nome }}</td>
                    <td>{{ $turma->data_inicio }}</td>
                    <td>{{ $turma->data_fim }}</td>
                    <td>{{ $turma->nr_horas }}</td>
                </tr>
            @endforeach
            </tbody>
        </table>
    @endif
@endsection
