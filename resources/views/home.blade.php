@extends(Auth::user()->tipo_user == 'formador' ? 'layouts.formador' : 'layouts.gestor')

@section('content')

<div class="d-flex justify-content-center align-items-start" style="height: 100vh;">
    <div class="text-center" style="margin-top: 25vh;">
        <h1 style="font-size: 4rem; color: #201544;">CESAE - PLATAFORMA DE DISPONIBILIDADES</h1>
        <br>
        <h1 style="font-size: 3rem; color: #201544;">Seja bem-vindo(a) {{ Auth::user()->nome }}!</h1>
        <br>
        <h1 style="font-size: 1.5rem; color: #201544;">(utiliza a barra lateral para navegar na plataforma)</h1>
    </div>
</div>


@endsection


