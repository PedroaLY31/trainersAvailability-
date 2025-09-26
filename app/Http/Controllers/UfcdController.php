<?php

namespace App\Http\Controllers;

use App\Models\Area;
use App\Models\Ufcd;
use App\Models\UfcdUser;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Auth;

class UfcdController extends Controller
{

    public function addUfcd(){
        $areas = Area::all();
        return view('ufcds.add_ufcds', compact('areas'));
    }

    public function showUfcd(){
        $areas = Area::all();
        $selectedArea = request()->input('area');

        $search = request()->input('search');

        $ufcds = $this->getUfcds($selectedArea, $search);

        return view('ufcds.show_ufcds', compact('ufcds', 'areas', 'search'));
    }

    public function getUfcds($areaId = null, $search = null){
        $query = Ufcd::query();

        if ($areaId) {
            $query->where('area_id', $areaId);
        }

        if ($search) {
            $query->where('nome', 'like', "%{$search}%");
        }

        $ufcds = $query->get();

        foreach ($ufcds as $ufcd) {
            $ufcd->area_name = Area::find($ufcd->area_id)->nome ?? 'N/A';
        }

        return $ufcds;
    }

    public function ufcdCreate(Request $request){
        if (isset($request->id)) {

            // dd($request->all());

            $request->validate([
                'nome' => 'required|max:50',
                'area_id' => 'required|exists:areas,id',
            ]);

            Ufcd::where('id', $request->id)->update([
                'nome' => $request->nome,
                'area_id' => $request->area_id,
            ]);

            return redirect()->back()->with('message', 'UFCD atualizada com sucesso!');

        } else {
            $request->validate([
                'nome' => 'required|string|max:50',
                'area_id' => 'required|exists:areas,id',
            ]);

            Ufcd::create([
                'nome' => $request->nome,
                'area_id' => $request->area_id,
            ]);
        }

        return redirect('/ufcds/show_ufcd')->with('message', 'UFCD criada com sucesso!');;
    }

    public function viewUfcd($id){
        $areas = Area::all();
        $ufcd = Ufcd::find($id);

        return view('ufcds.view_ufcds', compact('ufcd', 'areas'));
    }

    public function deleteUfcd($id) {
        Ufcd::where('id', $id)->delete();
        return back();
    }

    public function showUfcdFormador() {

        $formadorId = Auth::id();
        $areas = Area::all();

        $ufcdsFormador = UfcdUser::where('user_id', $formadorId)->pluck('ufcd_id');
        $ufcds = $this->getUfcds(request()->input('area'), request()->input('search'));

        return view('ufcds.show_ufcds_formador', compact('ufcds', 'ufcdsFormador', 'areas'));
    }

    public function addUfcdToFormador(Request $request) {
        $formadorId = Auth::id();
        $ufcdId = $request->input('ufcd_id');

        $exists = UfcdUser::where('user_id', $formadorId)->where('ufcd_id', $ufcdId)->exists();

        if (!$exists) {
            UfcdUser::create([
                'user_id' => $formadorId,
                'ufcd_id' => $ufcdId
            ]);
        }

        return redirect()->route('ufcd.formador');
    }


    public function minhasUfcds() {
        $formadorId = Auth::id();

        $ufcds = Ufcd::whereIn('id', function($query) use ($formadorId) {
            $query->select('ufcd_id')
                  ->from('ufcds_users')
                  ->where('user_id', $formadorId);
        })->get();

        foreach ($ufcds as $ufcd) {
            $ufcd->area_name = Area::find($ufcd->area_id)->nome ?? 'N/A';
        }

        return view('ufcds.minhas_ufcds', compact('ufcds'));
    }

    public function removerUfcd($id) {
        $formadorId = Auth::id();

        UfcdUser::where('user_id', $formadorId)->where('ufcd_id', $id)->delete();

        return redirect()->route('ufcd.minhas')->with('success', 'UFCD removida com sucesso!');
    }
}
