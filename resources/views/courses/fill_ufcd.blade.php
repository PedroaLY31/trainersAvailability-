@extends('layouts.gestor')
@section('content')
<form method="GET">
    @csrf
    <div class="d-flex justify-content-center m-2">
        <div class="text-center">
            <h2>{{ $ufcd->nome }}</h2>
        </div>
    </div>
    <a href="{{ url()->previous() }}" class="btn btn-secondary">Back</a>
    @if($commonUsers->isEmpty())
    <p class="mt-4">Não há formadores disponiveis</p>
    @else
    <table class="table mt-4">
        <thead>
            <tr>
                <th>Formadores Disponiveis</th>
                <th>Nr de disponibilidades</th>
                <th>Calendário</th>
            </tr>
        </thead>
        <tbody>
            @foreach ($commonUsers as $user)
                <tr>
                    <td>{{ $user->nome }}</td>
                    <td>{{$user->availability_count}}</td>
                    <td>
                        <a href="{{ route('calendar.show', ['formadorId' => $user->id]) }}" class="btn calendar-btn">Ver Calendário</a>
                    </td>
                </tr>
            @endforeach
        </tbody>
    </table>
    @endif
</form>
@endsection
