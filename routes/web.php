<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\HomeController;
use App\Http\Controllers\UserController;
use App\Http\Controllers\AvailabilityController;
use App\Http\Controllers\CourseController;
use App\Http\Controllers\CalendarController;
use App\Http\Controllers\LocationController;
use App\Http\Controllers\UfcdController;
use App\Http\Controllers\AreaController;

Route::get('/', function () {
    return view('welcome');
});

Route::get('/home', [HomeController::class, 'callHome']);

Route::get('/users/add_user', [UserController::class, 'addUser'])->name('user.add');
Route::get('/users/add_Gestor', [UserController::class, 'addUserGestor'])->name('userGestor.add');
Route::get('/users/add_Formador', [UserController::class, 'addUserFormador'])->name('userFormador.add');
Route::post('users/create_user', [UserController::class, 'userCreate'])->name('user.create');
Route::get('users/show_user', [UserController::class, 'showUser'])->name('user.show');
Route::get('users/show_formadores', [UserController::class, 'showFormadores'])->name('formadores.show');
Route::get('users/show_gestores', [UserController::class, 'showGestores'])->name('gestores.show');
Route::get('users/view/{id}', [UserController::class, 'viewUser'])->name('user.view');

Route::middleware(['auth'])->group(function () {
    Route::get('/availabilities', [AvailabilityController::class, 'allAvailabilities'])->name('availabilities.all');
    Route::get('/availabilities/create', [AvailabilityController::class, 'showForm'])->name('availabilities.create');
    Route::post('/availabilities/store', [AvailabilityController::class, 'store'])->name('availabilities.store');
    Route::get('/availabilities/{id}', [AvailabilityController::class, 'viewAvailability'])->name('availabilities.view');
    Route::get('/availabilities/{id}/edit', [AvailabilityController::class, 'edit'])->name('availabilities.edit');
    Route::put('/availabilities/{id}', [AvailabilityController::class, 'update'])->name('availabilities.update');
    Route::delete('/availabilities/{id}', [AvailabilityController::class, 'deleteAvailability'])->name('availabilities.delete');
});

Route::resource('courses', CourseController::class);
Route::get('/courses', [CourseController::class, 'index'])->name('courses.index');
Route::get('/turmas', [CourseController::class, 'turmas'])->name('courses.turmas');
Route::get('/courses/fill_courses/{id}', [CourseController::class, 'fillCourse'])->name('courses.fill');
Route::get('/courses/{course}/ufcd/{ufcd}', [CourseController::class, 'fillUfcd'])->name('course.ufcd_fill');

Route::get('/calendar', [CalendarController::class, 'showCalendar'])->name('calendar.show');
Route::post('/calendar/updateStatus', [CalendarController::class, 'updateAvailabilityStatus'])->name('calendar.updateStatus');

Route::resource('locations', LocationController::class);
Route::get('/assign-location', [LocationController::class, 'assignLocation'])->name('locations.assign');
Route::post('/assign-location', [LocationController::class, 'storeLocation'])->name('locations.storeFormador');

Route::get('/ufcds/add_ufcd', [UfcdController::class, 'addUfcd'])->name('ufcd.add');
Route::post('/ufcds/create_ufcd', [UfcdController::class, 'ufcdCreate'])->name('ufcd.create');
Route::get('/ufcds/show_ufcd', [UfcdController::class, 'showUfcd'])->name('ufcd.show');
Route::get('/ufcds/view/{id}', [UfcdController::class, 'viewUfcd'])->name('ufcd.view');
Route::get('/ufcds/delete/{id}', [UfcdController::class, 'deleteUfcd'])->name('ufcd.delete');

Route::get('/ufcds/show_ufcd_formador', [UfcdController::class, 'showUfcdFormador'])->name('ufcd.formador');
Route::post('/ufcds/add_to_formador', [UfcdController::class, 'addUfcdToFormador'])->name('ufcd.addToFormador');
Route::get('/ufcds/minhas_ufcds', [UfcdController::class, 'minhasUfcds'])->name('ufcd.minhas');
Route::get('/ufcds/remover/{id}', [UfcdController::class, 'removerUfcd'])->name('ufcd.remover');

Route::resource('areas', AreaController::class);
