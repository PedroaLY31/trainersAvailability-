<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;

class LocationController extends Controller
{
    public function index()
{
    $locations = \DB::table('locations')->get();
    return view('locations.index', compact('locations'));
}

    public function create()
    {
        return view('locations.create');
    }

    public function store(Request $request)
    {
    $request->validate([
        'distrito' => 'required|string|max:255',
    ]);

    \DB::table('locations')->insert([
        'distrito' => $request->distrito,
    ]);

    return redirect()->route('locations.index')->with('message', 'Localização criada com sucesso!');
    }

    public function edit($id)
    {
        $location = \DB::table('locations')->where('id', $id)->first();
        return view('locations.edit', compact('location'));
    }

    public function update(Request $request, $id){
        $request->validate([
            'distrito' => 'required|string|max:255',
        ]);

        \DB::table('locations')->where('id', $id)->update([
            'distrito' => $request->distrito,
        ]);

        return redirect()->back()->with('message', 'Localização atualizada com sucesso!');
    }

    public function destroy($id){

        $defaultLocationId = 6; // ID localizaçao "Indefinida" 

        $locationInUse = \DB::table('courses')->where('localizacao', $id)->exists();

        if ($locationInUse) {
            
            \DB::table('courses')->where('localizacao', $id)->update(['localizacao' => $defaultLocationId]);
        }

        \DB::table('locations')->where('id', $id)->delete();

        return redirect()->route('locations.index')->with('success', 'Location deleted successfully.');
    }

    public function assignLocation(){
        
    $locations = DB::table('locations')
        ->where('distrito', '<>', 'indefinida') 
        ->get();

    $userId = Auth::id();
    $assignedLocations = DB::table('locations_users')
        ->where('user_id', $userId)
        ->pluck('location_id')
        ->toArray();

    return view('locations.assign', compact('locations', 'assignedLocations'));
}

    public function storeLocation(Request $request)
    {
        $request->validate([
            'locations' => 'array',
            'locations.*' => 'exists:locations,id',
        ]);

        $userId = Auth::id();

        DB::table('locations_users')->where('user_id', $userId)->delete();

        if ($request->filled('locations')) {
           
            foreach ($request->locations as $locationId) {
                DB::table('locations_users')->insert([
                    'user_id' => $userId,
                    'location_id' => $locationId,
                    'created_at' => now(),
                    'updated_at' => now(),
                ]);
            }
        }

        return redirect()->back()->with('message', 'Localizações atualizadas com sucesso!');
    }

}
