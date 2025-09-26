@extends(Auth::user()->tipo_user === 'formador' ? 'layouts.formador' : 'layouts.gestor')

@section('content')

<div class="d-flex justify-content-center m-2">
    <div class="text-center">
        <h2>{{ isset($ufcd) ? 'Editar UFCD' : 'Adicionar UFCD' }}</h2>
    </div>
</div>

<form method="POST" action="{{ route('ufcd.create') }}" enctype="multipart/form-data">
    @csrf
    <input type="hidden" name="id" value="{{ $ufcd->id }}" id="">

    <div class="mb-3">
        <label for="exampleInputEmail1" class="form-label">Nome</label>
        <input type="text" value="{{ $ufcd->nome }}" name="nome" class="form-control" required>

        @error('nome')
            Nome Inválido!
        @enderror

    </div>

    <div class="mb-3 d-flex align-items-center">
        <label for="area_id" class="form-label me-3" style="white-space: nowrap;">Área de Formação</label>
        <select required name="area_id" id="area_id" class="form-control" style="width: 200px;">
        <option value="">Área de Formação</option>
            @foreach ($areas as $area)
                <option value="{{ $area->id }}">{{ $area->nome }}</option>
            @endforeach
        </select>

        @error('area_id')
            <div class="text-danger ms-2">Área Inválida!</div>
        @enderror
    </div>

    <button type="submit" class="btn btn-primary">Atualizar</button>

</form>

@endsection
