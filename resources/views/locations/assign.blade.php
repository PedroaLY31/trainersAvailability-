@extends('layouts.formador')

@section('content')

<div class="d-flex justify-content-center m-2">
    <div class="text-center">
        <h2>Atualizar Localizações</h2>
    </div>
</div>

<form action="{{ route('locations.storeFormador') }}" method="POST">
    @csrf
    <div class="m-5">
        <strong>Localizações:</strong>
        @foreach ($locations as $location)
            <div class="form-check">
                <input class="form-check-input" type="checkbox" name="locations[]" value="{{ $location->id }}"
                    id="location{{ $location->id }}"
                    {{ in_array($location->id, $assignedLocations) ? 'checked' : '' }}>
                <label class="form-check-label" for="location{{ $location->id }}">
                    {{ $location->distrito }}
                </label>
            </div>
        @endforeach
        <button type="submit" class="btn btn-primary mt-4">Submeter</button>
    </div>


</form>
@endsection

