<?php

namespace App\Http\Controllers;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request; 
use App\Models\Area;

class AreaController extends Controller
{

    public function index()
    {
        $areas = \DB::table('areas')->get();
        return view('areas.index', compact('areas'));
    }

    public function create()
    {
        return view('areas.create');
    }

    public function store(Request $request)
    {
        $request->validate([
            'nome' => 'required|string|max:100',
        ]);

        \DB::table('areas')->insert([
            'nome' => $request->nome,
        ]);

        return redirect()->route('ufcd.show')->with('message', 'Área criada com sucesso!');
    }

    public function edit($id)
    {
        $area = \DB::table('areas')->where('id', $id)->first();
        return view('areas.edit', compact('area'));
    }

    public function update(Request $request, $id)
    {
        $request->validate([
            'nome' => 'required|string|max:100',
        ]);

        \DB::table('areas')->where('id', $id)->update([
            'nome' => $request->nome,
        ]);

        return redirect()->route('areas.index')->with('success', 'Área atualizada com sucesso.');
    }

    public function destroy($id)
    {
        $defaultAreaId = 1; 

        $areaInUse = \DB::table('courses')->where('area_id', $id)->exists();

        if ($areaInUse) {
           
            \DB::table('courses')->where('area_id', $id)->update(['area_id' => $defaultAreaId]);
        }

        \DB::table('areas')->where('id', $id)->delete();

        return redirect()->route('areas.index')->with('success', 'Área deletada com sucesso.');
    }
}
    

