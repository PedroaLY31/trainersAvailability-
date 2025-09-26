<?php

namespace App\Http\Controllers;

use App\Models\Course;
use App\Models\Ufcd;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Carbon\Carbon;

class CourseController extends Controller
{
    public function index(Request $request){

    $estado = $request->input('estado');
    $userId = $request->input('user_id'); 
    $today = Carbon::now();

    $users = User::all();

    $query = DB::table('courses')
        ->join('courses_users', 'courses.id', '=', 'courses_users.curso_id')
        ->join('locations', 'courses.localizacao', '=', 'locations.id')
        ->select('courses.*', 'locations.distrito as localizacao_nome');

    if ($userId) {
        $query->where('courses_users.user_id', $userId);
    }

    if ($estado === 'emcurso') {
        $query->where('courses.data_inicio', '<=', $today)
              ->where('courses.data_fim', '>=', $today);
    } elseif ($estado === 'programado') {
        $query->where('courses.data_inicio', '>', $today);
    } elseif ($estado === 'concluido') {
        $query->where('courses.data_fim', '<', $today);
    }

    $courses = $query->get();

    return view('courses.index', compact('courses', 'users'));
}

    public function create(){

        $locations = DB::table('locations')->get(); 
        $ufcds = DB::table('ufcds')->get(); 

        return view('courses.create', compact('locations', 'ufcds'));
    }

    
    public function store(Request $request)
{
    
    $request->validate([
        'codigo' => 'required|string|max:255',
        'nome' => 'required|string|max:255',
        'data_inicio' => 'required|date',
        'data_fim' => 'required|date',
        'nr_horas' => 'required|integer|min:1',
        'localizacao' => 'required|exists:locations,id',
        'area' => 'required|string|max:255',
        'ufcd_ids' => 'required|array', 
    ]);

    try {
       
        $cursoId = DB::table('courses')->insertGetId([
            'codigo' => $request->codigo,
            'nome' => $request->nome,
            'data_inicio' => $request->data_inicio,
            'data_fim' => $request->data_fim,
            'nr_horas' => $request->nr_horas,
            'localizacao' => $request->localizacao,
            'area' => $request->area,
            'created_at' => now(),
            'updated_at' => now(),
        ]);

        DB::table('courses_users')->insert([
            'curso_id' => $cursoId,
            'user_id' => Auth::id(),
            'created_at' => now(),
            'updated_at' => now(),
        ]);

        
        foreach ($request->ufcd_ids as $ufcdId) { 
            DB::table('courses_ufcds')->insert([
                'curso_id' => $cursoId,
                'ufcd_id' => $ufcdId,
                'created_at' => now(),
                'updated_at' => now(),
            ]);
        }

        return redirect()->route('courses.index')->with('message', 'Curso criado com sucesso.');
    } catch (\Exception $e) {
        return back()->withErrors(['error' => 'Erro ao criar o curso: ' . $e->getMessage()]);
    }
}

    public function show($id){
        $course = DB::table('courses')
            ->where('courses.id', $id)
            ->first();

        if (!$course) {
            return redirect()->route('courses.index')->with('error', 'Curso não encontrado.');
        }

        $localizacao = DB::table('locations')
            ->join('courses', 'locations.id', '=', 'courses.localizacao') 
            ->where('courses.id', $id) 
            ->select('locations.distrito') 
            ->first();

        $ufcds = DB::table('courses_ufcds')
            ->join('ufcds', 'courses_ufcds.ufcd_id', '=', 'ufcds.id')
            ->where('courses_ufcds.curso_id', $id)
            ->select('ufcds.nome')
            ->get();

        return view('courses.show', compact('course', 'localizacao', 'ufcds'));
    }

    public function edit($id) {
        
        $course = DB::table('courses')->find($id);

        if (!$course) {
            return redirect()->route('courses.index')->with('error', 'Curso não encontrado.');
        }

        $localizacoes = DB::table('locations')->get();
        $ufcds = DB::table('ufcds')->get();

        $ufcdsSelecionados = DB::table('courses_ufcds')
            ->where('curso_id', $id)
            ->pluck('ufcd_id')
            ->toArray();

        return view('courses.edit', compact('course', 'localizacoes', 'ufcds', 'ufcdsSelecionados'));
    }

    public function update(Request $request, $id){

        $request->validate([
            'codigo' => 'required|string|max:255',
            'nome' => 'required|string|max:255',
            'localizacao' => 'required|exists:locations,id',
            'area' => 'required|string|max:255',
            'data_inicio' => 'required|date',
            'data_fim' => 'required|date',
            'ufcd_ids' => 'required|array', 
            'ufcd_ids.*' => 'exists:ufcds,id',
        ]);

        DB::table('courses')->where('id', $id)->update([
            'codigo' => $request->codigo,
            'nome' => $request->nome,
            'localizacao' => $request->localizacao,
            'area' => $request->area,
            'data_inicio' => $request->data_inicio,
            'data_fim' => $request->data_fim,
            'updated_at' => now(),
        ]);

        DB::table('courses_ufcds')->where('curso_id', $id)->delete();
        foreach ($request->ufcd_ids as $ufcdId) { 
            DB::table('courses_ufcds')->insert([
                'curso_id' => $id,
                'ufcd_id' => $ufcdId,
                'created_at' => now(),
                'updated_at' => now(),
            ]);
        }

        return redirect()->back()->with('message', 'Curso atualizado com sucesso!');
    }

    public function destroy($id){

        DB::table('courses_ufcds')->where('curso_id', $id)->delete(); 
        DB::table('courses_users')->where('curso_id', $id)->delete(); 

        DB::table('courses')->where('id', $id)->delete();

        return redirect()->route('courses.index')->with('message', 'Curso eliminado com sucesso.');
    }

    public function turmas(){

        $turmas = DB::table('courses')
            ->join('courses_ufcds', 'courses.id', '=', 'courses_ufcds.curso_id')
            ->join('ufcds', 'courses_ufcds.ufcd_id', '=', 'ufcds.id')
            ->join('courses_users', 'courses.id', '=', 'courses_users.curso_id')
            ->where('courses_users.user_id', Auth::id()) // Filtra pelo formador logado
            ->select('courses.id as course_id', 'courses.data_inicio', 'courses.data_fim', 'courses.nr_horas', 'ufcds.nome as ufcd_nome')
            ->get();

        return view('courses.turmas', compact('turmas'));
    }













    public function fillCourse($id){

        $localizacao = DB::table('locations')
        ->join('courses', 'locations.id', '=', 'courses.localizacao')
        ->where('courses.id', $id)
        ->select('locations.distrito')
        ->first();

        $courses = DB::table('courses')
        ->where('courses.id', $id)
        ->first();

        $ufcds = DB::table('courses_ufcds')
        ->join('ufcds', 'courses_ufcds.ufcd_id', '=', 'ufcds.id')
        ->where('courses_ufcds.curso_id', $id)
        ->select('ufcds.id', 'ufcds.nome', 'ufcds.area_id')
        ->get();

        $courses->ufcds = $ufcds;

        return view('courses.fill_course', compact('courses', 'localizacao'));
    }

    public function fillUfcd($courseID, $ufcdID){

        $course = Course::findOrFail($courseID);

        $ufcd = DB::table('ufcds')
        ->where('id', $ufcdID)
        ->select('nome')
        ->first();

        $usersUfcd = DB::table('ufcds_users')
        ->join('users', 'ufcds_users.user_id', '=', 'users.id')
        ->where('ufcds_users.ufcd_id', $ufcdID)
        ->select('users.nome', 'users.id')
        ->get();

        $availableUsers = DB::table('availabilities')
        ->join('users', 'availabilities.user_id', '=', 'users.id')
        ->where('availabilities.status', 'disponivel')
        ->where('availabilities.dia', '>=', $course->data_inicio)
        ->where('availabilities.dia', '<=', $course->data_fim)
        ->select('users.nome', 'users.id', DB::raw('COUNT(availabilities.id) as availability_count'))
        ->groupBy('users.id', 'users.nome')
        ->get();

        // dd($availableUsers);

        $usersUfcdIds = $usersUfcd->pluck('id'); // Get only the IDs from $usersUfcd
        $availableUsersIds = $availableUsers->pluck('id'); // Get only the IDs from $availableUsers

        // Intersect the user IDs
        $commonUserIds = $usersUfcdIds->intersect($availableUsersIds);

        // Get the full user objects from the intersection of IDs
        $commonUsers = $availableUsers->whereIn('id', $commonUserIds);

        return view('courses.fill_ufcd', compact('commonUsers', 'ufcd'));
    }

}
