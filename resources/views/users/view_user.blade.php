@extends(Auth::user()->tipo_user === 'formador' ? 'layouts.formador' : 'layouts.gestor')

@section('content')

<form method="POST" action="{{ route('user.create') }}" enctype="multipart/form-data">
    @csrf
    <input type="hidden" name="id" value="{{ $user->id }}" id="">

    <div class="mb-3">
        <label for="name" class="form-label">Nome</label>
        <input disabled type="text" value="{{ $user->nome }}" name="name" class="form-control" required>
        @error('name')
            <div class="text-danger">Nome inválido</div>
        @enderror
    </div>
    <div class="mb-3">
        <label for="email" class="form-label">Email</label>
        <input disabled type="email" value="{{ $user->email }}" name="email" class="form-control" id="email" aria-describedby="emailHelp">
        @error('email')
            <div class="text-danger">Email inválido</div>
        @enderror
    </div>

    <div class="mb-3">
        <label for="contaGoogle" class="form-label">Google Account</label>
        <input disabled type="text" value="" name="contacto" class="form-control" required>
        @error('contacto')
            <div class="text-danger">Contacto inválido</div>
        @enderror
    </div>

    <div class="mb-3">
        <label for="contacto" class="form-label">Contacto</label>
        <input type="text" value="{{ $user->telefone }}" name="contacto" class="form-control" required>
        @error('contacto')
            <div class="text-danger">Contacto inválido</div>
        @enderror
    </div>
    <div class="mb-3">
        <label for="morada" class="form-label">Morada</label>
        <input type="text" value="{{ $user->morada }}" name="morada" class="form-control" required>
        @error('morada')
            <div class="text-danger">Morada inválida</div>
        @enderror
    </div>

    @auth
        @if (Auth::user()->tipo_user == 'gestor')
            <div class="mb-3">
                <label for="estado" class="form-label">Estado</label>
                <select required name="estado" id="estado" class="form-control">
                    <option value="">Estado</option>
                    <option value="ativo" {{ $user->estado == 'ativo' ? 'selected' : '' }}>Ativo</option>
                    <option value="inativo" {{ $user->estado == 'inativo' ? 'selected' : '' }}>Inativo</option>
                </select>
                @error('estado')
                    <div class="text-danger">Estado inválido</div>
                @enderror
            </div>
        @else
            <input type="hidden" value="{{ $user->estado }}" name="estado" class="form-control" required>
        @endif
    @endauth

    <button type="submit" class="btn btn-primary">Atualizar</button>
</form>

@auth
    @if (Auth::user()->tipo_user == 'gestor' && Auth::user()->id === $user->id)
        <div class="d-flex justify-content-center mt-5">
            <div class="col-md-3">
                <a href="{{ route('user.add') }}" class="btn btn-primary">Adicionar novo utilizador</a>
            </div>
        </div>
    @endif
@endauth

@endsection
