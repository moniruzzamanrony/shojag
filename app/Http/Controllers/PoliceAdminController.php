<?php

namespace App\Http\Controllers;

use App\Models\Validation;
use App\Models\Alert;
use App\Models\User;
use League\Csv\Reader;
use Illuminate\Support\Facades\DB;
use Illuminate\Http\Request;
use Yajra\DataTables\Facades\DataTables;

class PoliceAdminController extends Controller
{

    public function policeadminlogin_fire(Request $request)
    {
        $request->validate([
            'email' => 'required|email',
            'password' => 'required|string|min:6',
        ]);

        $credentials = $request->only('email', 'password');

        return redirect()->route('policeadmin.dashboard');


        return back()->withErrors(['email' => 'The provided credentials do not match our records.']);
    }


    public function showImportForm()
    {
        return view('admin.police.import');
    }

    public function importpoliceemployees(Request $request)
    {
        $request->validate([
            'csv_file' => 'required|file|mimes:csv,txt',
        ]);

        $filePath = $request->file('csv_file')->getRealPath();

        // Read CSV file
        $csv = Reader::createFromPath($filePath, 'r');
        $csv->setHeaderOffset(0);
        $records = $csv->getRecords();

        DB::transaction(function () use ($records) {
            foreach ($records as $record) {
                // Check if the record has the required fields
                if (!empty($record['employee_id']) && !empty($record['name'])) {
                    Validation::updateOrCreate(
                        ['employee_id' => $record['employee_id']],
                        [
                            'name' => $record['name'],
                            'employee_id' => $record['employee_id'],
                            'phone' => $record['phone']
                        ]
                    );
                }
            }
        });

        return redirect()->route('total.police')->with('success', 'Police Added Successfully');
    }



    public function importpoliceemployees_new(Request $request){

    $request->validate([
        'csv_file' => 'required|file|mimes:csv,txt',
    ]);

    $filePath = $request->file('csv_file')->getRealPath();
    $csv = Reader::createFromPath($filePath, 'r');
    $csv->setHeaderOffset(0);
    $records = $csv->getRecords();

    // Determine total number of records to track progress
    $totalRecords = count(iterator_to_array($records));

    // Reset the iterator to process records
    $csv->rewind();

    // Set initial progress in session
    session(['csv_progress' => 0]);

    DB::transaction(function () use ($records, $totalRecords) {
        $processedRecords = 0;

        foreach ($records as $record) {
            // Process the CSV record
            if (!empty($record['employee_id']) && !empty($record['name'])) {
                Validation::updateOrCreate(
                    ['employee_id' => $record['employee_id']],
                    [
                        'name' => $record['name'],
                        'employee_id' => $record['employee_id'],
                        'phone' => $record['phone']
                    ]
                );
            }

            // Update the progress
            $processedRecords++;
            $progress = ($processedRecords / $totalRecords) * 100;
            session(['csv_progress' => $progress]);  // Update progress in session
        }
    });

    return response()->json([
        'message' => 'Police Added Successfully',
        'progress' => 100,
    ]);
}





public function total_police(Request $request)
{
    if ($request->ajax()) {
        $data = DB::table('validations')->orderBy('id', 'desc')->get();
        return Datatables::of($data)
            ->addIndexColumn()
            ->addColumn('action', function ($row) {
                $btn = '';
                $btn .= ' <button class="btn btn-warning btn-sm edit-btn" data-id="' . $row->id . '">
                <i class="bi bi-pencil"></i> Edit
              </button>';
                $btn .= ' <button class="btn btn-danger btn-sm delete-btn" data-id="' . $row->id . '">
                            <i class="bi bi-trash"></i> 
                          </button>';
                return $btn;
            })
            ->rawColumns(['action'])
            ->make(true);
    }

    return view('admin.police.total_police');
}


    public function police_create()
    {
        return view('admin.police.police_create');
    }

   

    public function police_store(Request $request)
    {
        $request->validate([
            'name' => 'required|string|max:255',
            'employee_id' => 'required|string|max:255',
            'phone' => 'required|string|max:255',
        ]);
        $police = new Validation();
        $police->name = $request->input('name');
        $police->employee_id = $request->input('employee_id');
        $police->phone = $request->input('phone');
        if ($police->save()) {
            return redirect()->route('police.index')->with('success', 'Police Added Successfully');
        } else {
            return redirect()->back()->with('error', 'Something went wrong');
        }
    }

    public function active_alert(Request $request)
    {
        if ($request->ajax()) {
            $data = Alert::query()->orderBy('id', 'desc')->whereIn('category_ids', [2]);
            return Datatables::of($data)
                ->addIndexColumn()

                ->addColumn('incident_name', function ($row) {
                    return $row->incident ? $row->incident->title_en : $row->custom_incident . ' - ' . 'custom';
                })

                ->addColumn('action', function ($row) {
                    $btn = ' <button class="btn btn-info btn-sm view-btn" data-id="' . $row->id . '">
                    <i class="bi bi-eye"></i> View</button>';
                    $btn .= ' <button class="btn btn-danger btn-sm delete-btn" data-id="' . $row->id . '">
                <i class="bi bi-trash"></i> 
                          </button>';
                    return $btn;
                })
                ->rawColumns(['action'])
                ->make(true);
        }
        return view('admin.police.active_alert');
    }

    public function showAlertDetails($id)
    {
    $alert = Alert::find($id);
    if (!$alert){
        return response()->json(['error' => 'Alert not found'], 404);
    }
    return response()->json($alert);
   }




    public function closed_alert(Request $request)
    {
        if ($request->ajax()) {
            $data = Alert::query()->orderBy('id', 'desc')->whereIn('category_ids', [2])->where('status', 3);
            return Datatables::of($data)
                ->addIndexColumn()

                ->addColumn('incident_name', function ($row) {
                    return $row->incident ? $row->incident->title_en : $row->custom_incident . ' - ' . 'custom';
                })

                ->addColumn('action', function ($row) {
                    $btn = ' <button class="btn btn-info btn-sm view-btn" data-id="' . $row->id . '">
                  <i class="bi bi-eye"></i> View</button>';
                    $btn .= ' <button class="btn btn-danger btn-sm delete-btn" data-id="' . $row->id . '">
                <i class="bi bi-trash"></i> 
                          </button>';
                    return $btn;
                })
                ->rawColumns(['action'])
                ->make(true);
        }
        return view('admin.police.closed_alert');
    }


    public function active_police(Request $request)
    {

        if ($request->ajax()) {

            $data = User::query()->where('type_id', [2])->orderBy('id', 'desc');

            return Datatables::of($data)
                ->addIndexColumn()

                ->addColumn('type_name', function ($row) {
                    return $row->type ? $row->type->name : 'N/A';
                })

                ->addColumn('employee_id', function ($row) {
                    return $row->police ? $row->police->police_id : 'N/A';
                })

                ->addColumn('action', function ($row) {
                
                 $btn = ' <button class="btn btn-info btn-sm view-btn" data-id="' . $row->id . '">
                  <i class="bi bi-eye"></i> View</button>';
        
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

        return view('admin.police.active_police');
    }


    public function showPoliceDetails($id)
    {
        $police = User::with(['type', 'police'])->find($id);
    
        if (!$police) {
            return response()->json(['error' => 'Police record not found'], 404);
        }
    
        return response()->json($police);
    }
    
    

    public function police_destroy(Request $request, $id)
    {
        $police = Validation::find($id);

        if ($police->delete()) {
            return response()->json(['success' => 'Record deleted successfully']);
        } else {
            return response()->json(['error' => 'Failed to delete record'], 500);
        }
    }

    public function police_edit($id){
        $record = DB::table('validations')->where('id', $id)->first();
        return response()->json($record);
    }

    public function police_update(Request $request, $id)
{
    $request->validate([
        'name' => 'required|string|max:255',
        'employee_id' => 'required|string|max:255',
        'phone' => 'required|string|max:20',
    ]);

    $updated = DB::table('validations')
        ->where('id', $id)
        ->update([
            'name' => $request->name,
            'employee_id' => $request->employee_id,
            'phone' => $request->phone,
        ]);

    if ($updated) {
        return response()->json(['success' => 'Record updated successfully']);
    } else {
        return response()->json(['error' => 'Failed to update record'], 500);
    }
}

}
