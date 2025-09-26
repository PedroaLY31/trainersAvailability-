<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;

class CalendarController extends Controller
{
    public function showCalendar(Request $request)
    {
        $currentDate = now();
        $events = collect();
        $endDate = now()->addMonths(12)->endOfMonth(); 

        while ($currentDate <= $endDate) {
            $daysInMonth = $currentDate->daysInMonth;

                for ($day = 1; $day <= $daysInMonth; $day++) {
                    $date = $currentDate->copy()->startOfMonth()->addDays($day - 1)->toDateString();


                    $formadorId = Auth::id();
                    if (Auth::user()->tipo_user == "gestor") {
                        $formadorId = $request->input("formadorId");
                    }

                    $availabilities = DB::table('availabilities')
                        ->where('user_id', $formadorId)
                        ->where('dia', $date)
                        ->get();

                    $morning = $availabilities->firstWhere('periodo', 'manha') ?? (object)[
                        'id' => null,
                        'periodo' => 'manha',
                        'status' => 'branco'
                    ];

                    $afternoon = $availabilities->firstWhere('periodo', 'tarde') ?? (object)[
                        'id' => null,
                        'periodo' => 'tarde',
                        'status' => 'branco'
                    ];

                    $events->push([
                        'id' => "morning-{$date}",
                        'title' => 'Manhã',
                        'start' => "{$date}T09:00:00",
                        'end' => "{$date}T13:00:00",
                        'backgroundColor' => $this->getColorForStatus($morning->status),
                        'extendedProps' => [
                            'state' => $morning->status,
                            'block' => 'manha',
                            'availability_id' => $morning->id
                        ]
                    ]);

                    $events->push([
                        'id' => "afternoon-{$date}",
                        'title' => 'Tarde',
                        'start' => "{$date}T14:00:00",
                        'end' => "{$date}T18:00:00",
                        'backgroundColor' => $this->getColorForStatus($afternoon->status),
                        'extendedProps' => [
                            'state' => $afternoon->status,
                            'block' => 'tarde',
                            'availability_id' => $afternoon->id
                        ]
                    ]);
                }

                $currentDate->addMonth();
            }

            return view('calendar.index', compact('events', 'formadorId', 'endDate'));
        }

    private function getColorForStatus($status)
    {
        return match ($status) {
            'disponivel' => 'green',
            'indisponivel' => 'red',
            'reservado' => 'blue',
            default => 'white',
        };
    }

    public function updateAvailabilityStatus(Request $request)
    {

        $validatedData = $request->validate([
            'id' => 'required|string',
            'newState' => 'required|string|in:branco,disponivel,indisponivel,reservado',
            'date' => 'required|date',
            'block' => 'required|string|in:manha,tarde',
            'formadorId' => 'string'
        ]);

        $newState = $validatedData['newState'];
        $date = $validatedData['date'];
        $block = $validatedData['block'];
        $formadorId = $validatedData['formadorId'];
        if(Auth::user()->tipo_user != "gestor" || $formadorId == null) {
            $formadorId = Auth::id();
        }

        DB::table('availabilities')->updateOrInsert(
            ['user_id' => $formadorId, 'dia' => $date, 'periodo' => $block],
            ['status' => $newState]
        );

        return response()->json(['status' => 'success', 'newState' => $newState]);
    }
}


