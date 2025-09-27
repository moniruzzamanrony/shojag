<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;

use App\Models\Fnf;
use App\Models\User;
use App\Models\Type;
use App\Models\Alert;
use App\Models\Review;
use App\Models\Payment;
use App\Models\Incident;
use App\Models\Category;
use App\Models\Validation;
use App\Models\Alertreport;
use App\Models\AlertResponse;
use Illuminate\Support\Str;
use App\Models\BusinessSetting;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Artisan;
use Yajra\DataTables\Facades\DataTables;

class AdminController extends Controller
{

  public function super_admin_login()
  {
    return view('admin.super_admin_login');
  }

  public function superadminlogin_fire(Request $request)
  {

    $request->validate([
      'email' => 'required|email',
      'password' => 'required|string|min:6',
    ]);

    $adminuser = DB::table('admins')->where('email', $request->email)->first();
    if ($adminuser) {
      if (Hash::check($request->password, $adminuser->password)) {
        $request->session()->regenerate();
        return redirect()->route('superadmin.dashboard');
      }
    }
  }

  public function superadmin_dashboard()
  {

    return view('admin.superadmin_dashboard');
  }

  public function user_fnf(Request $request)
  {
    if ($request->ajax()) {
      $data = Fnf::query()->orderBy('id', 'desc');
      return Datatables::of($data)
        ->addIndexColumn()

        ->addColumn('parent_phone', function ($row) {
          return $row->userparent ? $row->userparent->phone : 'N/A';
        })

        ->addColumn('fnf_status', function ($row) {
          return $row->status === 2 ? 'Acepted' : 'Pending';
        })

        ->addColumn('child_phone', function ($row) {
          return $row->userchild ? $row->userchild->phone : 'N/A';
        })

        ->addColumn('action', function ($row) {
          $btn = '<a href="" class="edit btn btn-primary btn-sm">View</a>';
          $btn .= ' <button class="btn btn-danger btn-sm delete-btn" data-id="' . $row->id . '">
          <i class="bi bi-trash"></i> 
                    </button>';
          return $btn;
        })

        ->rawColumns(['action'])
        ->make(true);
    }

    return view('admin.users_fnf');
  }

  public function user(Request $request)
  {
    if (!auth()->check() || auth()->user()->type_id !== 5) {
      return view('errors.404');
      if (auth()->check()) {
        abort(403, 'You do not have permission to access this area.');
      }
    }

    if ($request->ajax()) {

      $data = User::query()->whereNotIn('type_id', [5, 6])->orderBy('id', 'desc');

      return Datatables::of($data)
        ->addIndexColumn()

        ->addColumn('type_name', function ($row) {
          return $row->type ? $row->type->name : 'N/A';
        })

        ->addColumn('is_premium', function ($row) {
          return $row->premium_expire_at > now() ? 'Yes' : 'No';
        })

        ->addColumn('action', function ($row) {
          $btn = '<a href="' . route('users.show', $row->id) . '" class="edit btn btn-primary btn-sm">View</a>';
          $btn .= ' <button class="btn btn-danger btn-sm delete-btn" data-id="' . $row->id . '">
          <i class="bi bi-trash"></i> 
                    </button>';

          return $btn;
        })
        ->filterColumn('name', function ($query, $keyword) {
          $query->whereRaw("CONCAT(first_name, ' ', last_name) LIKE ?", ["%{$keyword}%"]);
        })
        ->rawColumns(['action'])
        ->make(true);
    }

    return view('admin.user.index');
  }

  public function show($id)
  {
    if (!auth()->check() || auth()->user()->type_id !== 5) {
      return view('errors.404');
      if (auth()->check()) {
        abort(403, 'You do not have permission to access this area.');
      }
    }
    $user = User::with('alert')->find($id);
    if (!$user) {
      return view('errors.404');
    }
    return view('admin.user.show', compact('user'));
  }

  public function edit($id)
  {
    if (!auth()->check() || auth()->user()->type_id !== 5) {
      return view('errors.404');
      if (auth()->check()) {
        abort(403, 'You do not have permission to access this area.');
      }
    }
    $user = User::find($id);
    return view('admin.user.edit', compact('user'));
  }

  public function update(Request $request, $id)
  {
    if (!auth()->check() || auth()->user()->type_id !== 5) {
      return view('errors.404');
      if (auth()->check()) {
        abort(403, 'You do not have permission to access this area.');
      }
    }
    $request->validate([
      'first_name' => 'required|string|max:255',
      'last_name' => 'required|string|max:255',
      'email' => 'required|email|max:255|unique:users,email,' . $id,
      'password' => 'nullable|string|min:8|confirmed',
    ]);

    // Find the user by ID
    $user = User::findOrFail($id);
    $user->first_name = $request->input('first_name');
    $user->last_name = $request->input('last_name');
    $user->email = $request->input('email');

    // Only update the password if it is provided
    if ($request->filled('password')) {
      $user->password = Hash::make($request->input('password'));
    }

    $user->save();
    return redirect()->route('users')->with('success', 'User updated successfully.');
  }

  public function destroy($id)
  {

    if (!auth()->check() || auth()->user()->type_id !== 5) {
      return response('Unauthorized.', 403);
      if (auth()->check()) {
        abort(403, 'You do not have permission to access this area.');
      }
    }

    $user = User::findOrFail($id);
    $user->alert?->each->delete();
    $user->created_alert_response?->each->delete(); // when any user delete himself then delete all alert response againet which alert created by him
    $user->alertresponse?->each->delete();
    $user->fnf?->each->delete();
    $user->fnfchild?->each->delete(); // when any user delete himself then delete fnf which other user added him
    $user->delete();

    return response()->json(['message' => 'User deleted successfully.']);
  }


  public function allalert(Request $request)
  {

    if ($request->ajax()) {

      $data = Alert::query()->orderBy('id', 'desc');

      return Datatables::of($data)
        ->addIndexColumn()

        // Limit the character length of description
        ->editColumn('description', function ($row) {
          return Str::limit($row->description, 50, '...');
        })

        ->addColumn('user_name', function ($row) {
          return $row->user ? $row->user->first_name . ' ' . $row->user->last_name : 'N/A';
        })

        ->addColumn('user_phone', function ($row) {
          return $row->user ? $row->user->phone : 'N/A';
        })

        ->addColumn('alert_response', function ($row) {
          return $row->responses ? count($row->responses) : 0;
        })

        ->addColumn('incident_name', function ($row) {
          return $row->incident ? $row->incident->title_en : $row->custom_incident;
        })

        ->addColumn('action', function ($row) {
          $btn = '<a href="' . route('users.show', $row->id) . '" class="edit btn btn-primary btn-sm">View</a>';
          $btn .= ' <button class="btn btn-danger btn-sm delete-btn" data-id="' . $row->id . '">
          <i class="bi bi-trash"></i> 
                    </button>';
          return $btn;
        })
        ->rawColumns(['action'])
        ->make(true);
    }

    return view('admin.alert');
  }

  public function alertshow($id)
  {
    if (!auth()->check() || auth()->user()->type_id !== 5) {
      return response('Unauthorized.', 403);
      if (auth()->check()) {
        abort(403, 'You do not have permission to access this area.');
      }
    }

    $alert = Alert::find($id);
    return view('admin.alertshow', compact('alert'));
  }

  public function editalert($id)
  {
    if (!auth()->check() || auth()->user()->type_id !== 5) {
      return response('Unauthorized.', 403);
      if (auth()->check()) {
        abort(403, 'You do not have permission to access this area.');
      }
    }
    $user = Alert::find($id);
    return view('admin.user.edit', compact('user'));
  }

  public function updatealert(Request $request, $id)
  {
    $request->validate([
      'first_name' => 'required|string|max:255',
      'last_name' => 'required|string|max:255',
      'email' => 'required|email|max:255|unique:users,email,' . $id,
      'password' => 'nullable|string|min:8|confirmed',
    ]);

    // Find the user by ID
    $user = Alert::findOrFail($id);
    $user->first_name = $request->input('first_name');
    $user->last_name = $request->input('last_name');
    $user->email = $request->input('email');

    $user->save();
    return redirect()->route('users')->with('success', 'User updated successfully.');
  }

  public function alertdestroy($id)
  {
    $alert = Alert::find($id);
    $alert->delete();
    return redirect()->route('alert')->with('success', 'Alert deleted successfully.');
  }

  public function payment_method()
  {
    $validation = Validation::all();
    return view('admin.payment_method', compact('validation'));
  }

  public function rating(Request $request)
  {

    if (!auth()->check() || auth()->user()->type_id !== 5) {
      return view('errors.404');
      if (auth()->check()) {
        abort(403, 'You do not have permission to access this area.');
      }
    }

    if ($request->ajax()) {
      $data = Review::query()->orderBy('id', 'desc');
      return Datatables::of($data)
        ->addIndexColumn()

        ->addColumn('user_name', function ($row) {
          return $row->user ? $row->user->first_name . ' ' . $row->user->last_name : 'N/A';
        })

        ->addColumn('user_phone', function ($row) {
          return $row->user->phone;
        })

        ->addColumn('action', function ($row) {
          $btn = '<a href="' . route('users.show', $row->id) . '" class="edit btn btn-primary btn-sm">View</a>';
          $btn .= ' <button class="btn btn-danger btn-sm delete-btn" data-id="' . $row->id . '" data-url="' . route('review.destroy', $row->id) . '">
          <i class="bi bi-trash"></i> 
          </button>';

          return $btn;
        })
        ->rawColumns(['rating', 'action'])
        ->make(true);
    }

    return view('admin.rating');
  }


  public function ratingdestroy($id)
  {
      $review = Review::find($id);
  
      if (!$review) {
          return response()->json(['message' => 'Review not found.'], 404);
      }
  
      $review->delete();
  
      return response()->json(['message' => 'Review deleted successfully.']);
  }
  

  public function payment(Request $request)
  {

    if (!auth()->check() || auth()->user()->type_id !== 5) {
      return view('errors.404');
      if (auth()->check()) {
        abort(403, 'You do not have permission to access this area.');
      }
    }

    if ($request->ajax()) {
      $data = Payment::query()->orderBy('id', 'desc');
      return Datatables::of($data)
        ->addIndexColumn()

        ->addColumn('user_name', function ($row) {
          return $row->user ? $row->user->first_name . $row->user->last_name : 'N/A';
        })
        ->addColumn('user_phone', function ($row) {
          return $row->user ? $row->user->phone : 'N/A';
        })
        ->addColumn('user_email', function ($row) {
          return $row->user ? $row->user->email : 'N/A';
        })

        ->addColumn('action', function ($row) {
          $btn = '<a href="' . route('users.show', $row->id) . '" class="edit btn btn-primary btn-sm">View</a>';
          $btn .= ' <button class="btn btn-danger btn-sm delete-btn" data-id="' . $row->id . '">
          <i class="bi bi-trash"></i> 
                    </button>';
          return $btn;
        })
        ->rawColumns(['action'])
        ->make(true);
    }

    return view('admin.payment');
  }

  public function incident(Request $request)
  {
    if ($request->ajax()) {
      $data = Incident::with('category')->select('incidents.*');

      return DataTables::of($data)
        ->addIndexColumn()

        ->addColumn('category_id', function ($row) {
          return $row->category ? $row->category->name : 'N/A';
        })

        ->addColumn('incident_category', function ($row) {
          return $row->incidentcategory ? $row->incidentcategory->name_en : 'N/A';
        })

        ->filterColumn('category_id', function ($query, $keyword) {
          $query->whereHas('category', function ($q) use ($keyword) {
            $q->where('name', 'LIKE', "%{$keyword}%");
          });
        })

        ->addColumn('action', function ($row) {
          $btn = '<a href="javascript:void(0)" data-id="' . $row->id . '" class="btn btn-success btn-sm edit-btn">
                            <i class="bi bi-pencil-square"></i> Edit
                        </a>';
          $btn .= ' <button class="btn btn-danger btn-sm delete-btn" data-id="' . $row->id . '">
                            <i class="bi bi-trash"></i>
                          </button>';
          return $btn;
        })

        ->rawColumns(['action'])
        ->make(true);
    }

    $categories = Category::all();

    return view('admin.incident', compact('categories'));
  }


  public function edit_incident($id)
  {
    $incident = Incident::with('category')->findOrFail($id);
    $categories = Category::all();

    return response()->json([
      'incident' => $incident,
      'categories' => $categories
    ]);
  }


  public function update_incident(Request $request, $id)
  {

    $incident = Incident::findOrFail($id);
    $incident->update([
      'category_id' => $request->category_id,
      'title_en' => $request->title_en,
      'title_bn' => $request->title_bn,
      'tags' => $request->tags
    ]);

    return response()->json(['success' => 'Incident updated successfully.']);
  }


  public function alert_response(Request $request)
  {

    if ($request->ajax()) {
      $data = Alertresponse::query()->orderBy('id', 'desc');
      return Datatables::of($data)
        ->addIndexColumn()
        ->addColumn('action', function ($row) {
          $btn = '<a href="' . route('users.show', $row->id) . '" class="edit btn btn-primary btn-sm">View</a>';
          $btn .= ' <button class="btn btn-danger btn-sm delete-btn" data-id="' . $row->id . '">
          <i class="bi bi-trash"></i> 
                    </button>';
          return $btn;
        })
        ->rawColumns(['action'])
        ->make(true);
    }

    return view('admin.alert_response');
  }


  public function alert_report(Request $request)
  {

    if ($request->ajax()) {
      $data = Alertreport::query()->orderBy('id', 'desc');
      return Datatables::of($data)
        ->addIndexColumn()

        ->addColumn('action', function ($row) {
          $btn = '<a href="' . route('users.show', $row->id) . '" class="edit btn btn-primary btn-sm">View</a>';
          $btn .= ' <button class="btn btn-danger btn-sm delete-btn" data-id="' . $row->id . '">
          <i class="bi bi-trash"></i> 
                    </button>';

          return $btn;
        })
        ->rawColumns(['action'])
        ->make(true);
    }

    return view('admin.alert_report');
  }


  public function user_type(Request $request)
  {
    if ($request->ajax()) {
      $data = Type::query()->orderBy('id', 'desc')->get();
      return Datatables::of($data)
        ->make(true);
    }
    return view('admin.user_type');
  }
}
