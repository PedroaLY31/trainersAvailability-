@extends('layouts.gestor')

@section('content')

    <div class="d-flex justify-content-center m-2">
        <div class="text-center">
            <h2>{{ isset($location) ? 'Editar localização' : 'Adicionar Localização' }}</h2>
        </div>
    </div>
   
    <form action="{{ route('locations.store') }}" method="POST">
    @csrf
    <div class="d-flex align-items-center mt-4">
        <label for="distrito" class="me-2">Distrito:</label>
        <input
            type="text"
            id="distrito"
            name="distrito"
            value="{{ old('distrito') }}"
            class="form-control me-2"
            style="width: 300px;"
        >
        <button type="submit" class="btn btn-info">Add</button>
    </div>
    </form>

    
@endsection
