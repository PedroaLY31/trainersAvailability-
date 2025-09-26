@extends('layouts.gestor')
@section('content')

<div class="container">
    <div class="d-flex justify-content-center m-2">
        <div class="text-center">
            <h2>Registo de utilizador</h2>
        </div>
    </div>
    <form method="POST" action="{{ route('user.create') }}">
        @csrf
        <div class="form-group mb-3">
            <label for="exampleFormControlSelect1">Tipo de utilizador</label>
            <select class="form-control" id="exampleFormControlSelect1" name="tipo_user">
                <option value="formador">Formador</option>
                <option value="gestor">Gestor</option>
            </select>
        </div>
        <input type="hidden" name="registration_type" id="registration_type" value="formador">
        <div class="mb-3">
            <label for="exampleInputEmail1" class="form-label">Nome</label>
            <input type="text" name="nome" class="form-control" required>
            @error('name')
                name inválido
            @enderror
        </div>
        <div class="mb-3">
            <label for="exampleInputEmail1" class="form-label">Email</label>
            <input type="email" name="email" class="form-control" id="exampleInputEmail1" aria-describedby="emailHelp"
                required>
            @error('email')
                email inválido
            @enderror
        </div>
        <div class="mb-3">
            <label for="exampleInputEmail1" class="form-label">Contacto</label>
            <input type="text" name="contacto" class="form-control" id="exampleInputEmail1" aria-describedby="emailHelp"
                required>
            @error('email')
                contacto inválido
            @enderror
        </div>
        <div class="mb-3">
            <label for="exampleInputEmail1" class="form-label">Morada</label>
            <input type="text" name="morada" class="form-control" id="exampleInputEmail1" aria-describedby="emailHelp"
                required>
            @error('email')
                Morada inválida
            @enderror
        </div>
        <div class="mb-3">
            <label for="exampleInputPassword1" class="form-label">Password</label>
            <input type="password" name="password" class="form-control" id="exampleInputPassword1" required>
            @error('password')
                password inválida.
            @enderror
        </div>
        <div class="mb-3">
            <label for="password_confirmation" class="form-label">Confirmar Password</label>
            <input type="password" name="password_confirmation" class="form-control" required>
            @error('password_confirmation')
                As passwords não coincidem
            @enderror
        </div>
        <button type="submit" class="btn btn-primary">Registar</button>
    </form>
</div>

<script>
    document.getElementById('exampleFormControlSelect1').addEventListener('change', function() {
        document.getElementById('registration_type').value = this.value;
    });
</script>

@endsection