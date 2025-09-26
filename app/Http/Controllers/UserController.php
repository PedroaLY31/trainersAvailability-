<?php

namespace App\Http\Controllers;

use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Auth;

class UserController extends Controller
{
    public function addUser(){
        return view('users.add_users');
    }

    public function addUserGestor(){
        return view('users.add_userGestor');
    }

    public function addUserFormador(){
        return view('users.add_userFormador');
    }

    public function showUser(){
        $search = request()->search;
        $estado = request()->estado;
        $tipo = request()->tipo;
        $users = $this->getUsers($search, $estado, $tipo);
        return view('users.show_users', compact('users'));
    }

    public function getUsers($search, $estado, $tipo){
        $query = User::query();
        if($search){
            $query->where('nome', 'like', "%{$search}%");
        }
        if($estado){
            $query->where('estado', $estado);
        }

        if($tipo){
            $query->where('tipo_user', $tipo);
        }
        $users = $query->get();
        return $users;
    }

    public function showFormadores(){
        $search = request()->search;
        $estado = request()->estado;
        $tipo = request()->tipo;
        $users = $this->getFormadores($search, $estado);
        return view('users.show_formadores', compact('users'));
    }

    public function getFormadores($search, $estado){
        $query = User::query();

        $query->where('tipo_user', 'formador');

        if ($search) {
            $query->where('nome', 'like', "%{$search}%");
        }
        if ($estado) {
            $query->where('estado', $estado);
        }

        $users = $query->get();
        return $users;
    }

    public function showGestores(){
        $search = request()->search;
        $estado = request()->estado;
        $tipo = request()->tipo;
        $users = $this->getGestores($search, $estado);
        return view('users.show_gestores', compact('users'));
    }

    public function getGestores($search, $estado){
        $query = User::query();

        $query->where('tipo_user', 'gestor');

        if ($search) {
            $query->where('nome', 'like', "%{$search}%");
        }
        if ($estado) {
            $query->where('estado', $estado);
        }

        $users = $query->get();
        return $users;
    }

    public function userCreate(Request $request){

        if(isset($request->id)){

            $request->validate([
                'contacto' => 'required|min:9|max:13',
                'morada' => 'required|max:100',

            ]);

            User::where('id', $request->id)->update([
                'telefone' => $request->contacto,
                'morada' => $request->morada,
                'estado' => $request->estado,
            ]);

            return redirect()->back()->with('message', 'Utilizador atualizado com sucesso!');

        } else {
            $request->validate([
                'nome'=>'required|string|max:50',
                'email' => 'required|string|email|max:50|unique:users,email',
                'contacto' => 'required|min:9|max:13',
                'morada' => 'required|max:100',
                'password' => 'required|min:6|confirmed',
                'tipo_user' => 'required|string|in:formador,gestor',

            ]);

            User::insert([
                'nome' => $request->nome,
                'email' => $request->email,
                'telefone' => $request->contacto,
                'morada' => $request->morada,
                'password' =>Hash::make($request->password),
                'tipo_user' => $request->tipo_user,
            ]);

        }

        if ($request->tipo_user === 'gestor') {
            return redirect('/users/show_gestores')->with('message', 'Gestor criado com sucesso!');
        } else {
            return redirect('/users/show_formadores')->with('message', 'Formador criado com sucesso!');
        }
    }

    public function viewUser($id){
        $user = User::where('id', $id)->first();
        return view ('users.view_user', compact('user'));
    }


}
