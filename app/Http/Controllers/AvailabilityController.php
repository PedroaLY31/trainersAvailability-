<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;

class AvailabilityController extends Controller
{
    public function allAvailabilities(){
        $availabilities=[];

        if (Auth::user()->tipo_user == 'formador') {
            $availabilities = $this->getAvailabilities(Auth::id());
        }
       
        else if (Auth::user()->tipo_user == 'gestor') {
            $availabilities = $this->getAllTrainersAvailabilities();
        }

        return view('availabilities.show_availabilities', compact('availabilities'));
    }

    protected function getAvailabilities($userId = null){
        
        if ($userId) {
            return DB::table('availabilities')
                ->where('user_id', $userId)
                ->select('availabilities.*')
                ->get();
        }
    }

    protected function getAllTrainersAvailabilities(){
        return DB::table('availabilities')
            ->join('users', 'users.id', '=', 'availabilities.user_id')
            ->select('users.nome as nome_formador', 'availabilities.*')
            ->get();
    }

    public function viewAvailability($id){
        $availability = $this->getAvailabilityById($id);

        if (!$availability || (Auth::user()->tipo_user == 'formador' && $availability->user_id != Auth::id())) {
            return redirect()->route('availabilities.all')->with('error', 'Disponibilidade não encontrada ou acesso negado.');
        }

        return view('availabilities.view_availability', compact('availability'));
    }

    protected function getAvailabilityById($id){
        return DB::table('availabilities')
            ->where('availabilities.id', $id)
            ->join('users', 'users.id', '=', 'availabilities.user_id')
            ->select('availabilities.*', 'users.nome as formador_name')
            ->first();
    }

    public function showForm(){

        if (Auth::user()->tipo_user != 'formador') {
            return redirect()->route('availabilities.all')->with('error', 'Apenas formadores podem criar disponibilidades.');
        }

        return view('availabilities.form', compact('availability'));
    }

    public function store(Request $request){

        $request->validate([
            'dia' => 'required|date',
            'manha' => 'in:branco,disponivel,indisponivel',
            'tarde' => 'in:branco,disponivel,indisponivel',
            'status' => 'required|in:disponivel,indisponivel,reservado',
        ]);

        DB::table('availabilities')->insert([
            'user_id' => Auth::id(),
            'dia' => $request->dia,
            'manha' => $request->manha,
            'tarde' => $request->tarde,
            'created_at' => now(),
            'updated_at' => now(),
        ]);

        return redirect()->route('availabilities.all')->with('message', 'Disponibilidade adicionada com sucesso.');
    }

    public function edit($id){
        $availability = $this->getAvailabilityById($id);

        if (!$availability) {
            return redirect()->route('availabilities.all')->with('error', 'Disponibilidade não encontrada.');
        }

        if (Auth::user()->tipo_user == 'formador' && $availability->user_id != Auth::id()) {
            return redirect()->route('availabilities.all')->with('error', 'Acesso negado.');
        }

        return view('availabilities.form', compact('availability'));
    }

    public function update(Request $request, $id){
        $availability = $this->getAvailabilityById($id);

        if (!$availability) {
            return redirect()->route('availabilities.all')->with('error', 'Disponibilidade não encontrada.');
        }

        if (Auth::user()->tipo_user == 'formador' && $availability->user_id != Auth::id()) {
            return redirect()->route('availabilities.all')->with('error', 'Acesso negado.');
        }

        $request->validate([
            'dia' => 'required|date',
            'manha' => 'in:branco,disponivel,indisponivel',
            'tarde' => 'in:branco,disponivel,indisponivel',
            'status' => 'required|in:disponivel,indisponivel,reservado',
        ]);

        DB::table('availabilities')
            ->where('id', $id)
            ->update([
                'date' => $request->date,
                'manha' => $request->manha,
                'tarde' => $request->tarde,
                'status' => $request->status
            ]);

        return redirect()->route('availabilities.all')->with('message', 'Disponibilidade atualizada com sucesso!');
    }

    public function deleteAvailability($id){
        $availability = $this->getAvailabilityById($id);

        if (!$availability || Auth::user()->tipo_user != 'formador' || $availability->user_id != Auth::id()) {
            return redirect()->route('availabilities.all')->with('error', 'Disponibilidade não encontrada ou acesso negado.');
        }

        DB::table('availabilities')->where('id', $id)->delete();

        return back()->with('message', 'Disponibilidade apagada com sucesso.');
    }
}
