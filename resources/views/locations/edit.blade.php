@extends('layouts.gestor')

@section('content')

<div aria-live="polite" aria-atomic="true" class="position-relative">
    <div class="toast-container position-absolute top-0 end-0 p-3">
        @if(session('message'))
            <div class="toast" role="alert" aria-live="assertive" aria-atomic="true" id="messageToast">
                <div class="toast-header">
                    <strong class="me-auto">Notificação</strong>
                    <button type="button" class="btn-close" data-bs-dismiss="toast" aria-label="Close"></button>
                </div>
                <div class="toast-body">
                    {{ session('message') }}
                </div>
            </div>
        @endif
    </div>
</div>

    <div class="d-flex justify-content-center m-2">
        <div class="text-center">
            <h2>{{ isset($location) ? 'Editar localização' : 'Adicionar Localização' }}</h2>
        </div>
    </div>

    <form action="{{ isset($location) ? route('locations.update', $location->id) : route('locations.store') }}" method="POST">
        @csrf
        @if(isset($location))
            @method('PUT')
        @endif
        <div class="d-flex align-items-center mt-4">
            <label for="distrito" class="me-2">Distrito:</label>
            <input
                type="text"
                id="distrito"
                name="distrito"
                value="{{ old('distrito', $location->distrito ?? '') }}"
                class="form-control me-2"
                style="width: 300px;"
            >
            <button type="submit" class="btn btn-info">{{ isset($location) ? 'Update' : 'Add' }}</button>
        </div>

    </form>
@endsection
