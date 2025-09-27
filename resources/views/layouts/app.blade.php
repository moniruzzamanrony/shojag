<!doctype html>
<html lang="{{ str_replace('_', '-', app()->getLocale()) }}">

<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
   <!-- Favicon -->
     <link rel="icon" href="https://shojag.com/assets/img/favicon.png" type="image/x-icon">
    <link rel="apple-touch-icon" href="https://shojag.com/assets/img/favicon.png">
    <!-- CSRF Token -->
    <meta name="csrf-token" content="{{ csrf_token() }}">

    <title>{{ config('app.name', 'Shojag') }}</title>

    <!-- Fonts -->
    <link rel="dns-prefetch" href="//fonts.bunny.net">
    <link href="https://fonts.bunny.net/css?family=Nunito" rel="stylesheet">

   <!-- css -->
   <link href="{{ asset('assets/css/adminstyle.css') }}" rel="stylesheet">

    <!-- Bootstrap CSS -->
    <!-- Add this in the <head> section -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Add Bootstrap Icons CDN -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css">

    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <link href="https://cdn.datatables.net/1.11.4/css/dataTables.bootstrap5.min.css" rel="stylesheet">


    <script src="https://cdn.datatables.net/1.11.4/js/dataTables.bootstrap5.min.js"></script>

    <!-- jQuery -->
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

    <!-- DataTables JS -->
    <script src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>
    <script src="https://cdn.datatables.net/buttons/2.3.6/js/dataTables.buttons.min.js"></script>
    <script src="https://cdn.datatables.net/buttons/2.3.6/js/buttons.html5.min.js"></script>
    <script src="https://cdn.datatables.net/buttons/2.3.6/js/buttons.print.min.js"></script>
    <script src="https://cdn.datatables.net/buttons/2.3.6/js/buttons.colVis.min.js"></script>
    <script src="https://cdn.datatables.net/responsive/2.5.0/js/dataTables.responsive.min.js"></script>

    <!-- JSZip & PDFMake (Required for Export Features) -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jszip/3.10.1/jszip.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/pdfmake/0.1.53/pdfmake.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/pdfmake/0.1.53/vfs_fonts.js"></script>

</head>

<body>

    <div id="app">
        <!-- Sidebar -->
        <div class="d-flex">
            @if(Auth::check())
            <nav id="sidebar" class="sidebar bg-dark shadow">
                <div class="sidebar-header text-center py-2">
                    <div style="max-width: 70px; max-height: 70px; overflow: hidden; margin-left: 50px;">
                        <a href="{{ url('/') }}">
                            <img src="{{asset('assets/img/logo.png')}}" alt="Logo" style="width: 100%; height: auto;">
                        </a>
                    </div>
                    <button id="toggleSidebar" class="btn btn-sm btn-outline-light d-md-none">
                        Toggle Menu
                    </button>
                </div>

                <ul class="list-unstyled components">
                    <li class="nav-item {{ request()->is('dashboard') ? 'active' : '' }}">
                        <a href="{{ url('/dashboard') }}" class="nav-link text-white">
                            <i class="fas fa-tachometer-alt me-2"></i> Dashboard
                        </a>
                    </li>

                    <li class="nav-item {{ request()->is('users') ? 'active' : '' }}">
                        <a href="{{route('users')}}" class="nav-link text-white">
                            <i class="fas fa-users me-2"></i> Users
                        </a>
                    </li>

                    <li class="nav-item {{ request()->is('incidents') ? 'active' : '' }}">
                        <a href="{{route('user_fnf.index')}}" class="nav-link text-white">
                            <i class="fas fa-users me-2"></i>FnF
                        </a>
                    </li>

                    <li class="nav-item {{ request()->is('alert') ? 'active' : '' }}">
                        <a href="{{route('alert')}}" class="nav-link text-white">
                            <i class="fas fa-bell me-2"></i> Alerts
                        </a>
                    </li>

                    <li class="nav-item {{ request()->is('alert.report') ? 'active' : '' }}">
                        <a href="{{route('alert.response')}}" class="nav-link text-white">
                            <i class="fas fa-bell me-2"></i> Alerts Response
                        </a>
                    </li>

                    <li class="nav-item {{ request()->is('alert.report') ? 'active' : '' }}">
                        <a href="{{route('alert.report')}}" class="nav-link text-white">
                            <i class="fas fa-bell me-2"></i> Alerts Reports
                        </a>
                    </li>

                    <li class="nav-item {{ request()->is('payment') ? 'active' : '' }}">
                        <a href="{{route('payment')}}" class="nav-link text-white">
                            <i class="fas fa-money-bill me-2"></i> Payments
                        </a>
                    </li>



                    <li class="nav-item {{ request()->is('rating') ? 'active' : '' }}">
                        <a href="{{route('rating')}}" class="nav-link text-white">
                            <i class="fas fa-star me-2"></i> User Feedback
                        </a>
                    </li>

                    <li class="nav-item {{ request()->is('incident') ? 'active' : '' }}">
                        <a href="{{route('incident.index')}}" class="nav-link text-white">
                            <i class="fas fa-exclamation-triangle me-2"></i> Incidents
                        </a>
                    </li>

                    <li class="nav-item {{ request()->is('user-type') ? 'active' : '' }}">
                        <a href="{{route('user.type')}}" class="nav-link text-white">
                            <i class="fas fa-exclamation-triangle me-2"></i> User Type
                        </a>
                    </li>
                </ul>
            </nav>
            @endif
            <!-- Main Content -->
            <div class="content w-100">
           
                <nav class="navbar navbar-expand-md navbar-light shadow-sm">
                    <div class="container">
                        <a class="navbar-brand" href="{{ url('/') }}">
                            {{ config('app.name', 'Shojag') }}
                        </a>
                        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="{{ __('Toggle navigation') }}">
                            <span class="navbar-toggler-icon"></span>
                        </button>

                        <div class="collapse navbar-collapse" id="navbarSupportedContent">
                            <!-- Left Side Of Navbar -->
                            <ul class="navbar-nav me-auto"></ul>

                            <!-- Right Side Of Navbar -->
                            <ul class="navbar-nav ms-auto">
                            @guest
                            @else
                                <li class="nav-item dropdown">
                                    <a id="navbarDropdown" class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" aria-haspopup="true" aria-expanded="false" v-pre>
                                        {{ Auth::user()->name }}
                                    </a>

                                    <div class="dropdown-menu dropdown-menu-end" aria-labelledby="navbarDropdown">
                                        <a class="dropdown-item" href="{{ route('logout') }}"
                                            onclick="event.preventDefault();
                                                        document.getElementById('logout-form').submit();">
                                            {{ __('Logout') }}
                                        </a>

                                        <form id="logout-form" action="{{ route('logout') }}" method="POST" class="d-none">
                                            @csrf
                                        </form>
                                    </div>
                                </li>
                                @endguest
                            </ul>
                        </div>
                    </div>
                </nav>
                
                <main class="py-4">
                    @yield('content')
                </main>
            </div>
        </div>
    </div>


    <script src="https://cdnjs.cloudflare.com/ajax/libs/sweetalert/2.1.0/sweetalert.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script type="text/javascript">
        $('.show_confirm').click(function(event) {
            var form = $(this).closest("form");
            var name = $(this).data("name");
            event.preventDefault();
            swal({
                    title: `Are you sure you want to delete?`,
                    text: "If you delete this, it will be deleted.",
                    icon: "warning",
                    buttons: true,
                    dangerMode: true,
                })
                .then((willDelete) => {
                    if (willDelete) {
                        form.submit();
                    }
                });
        });

        document.addEventListener("DOMContentLoaded", function() {
            var sidebarToggle = document.getElementById("toggleSidebar");
            if (sidebarToggle) {
                sidebarToggle.addEventListener("click", function() {
                    document.getElementById("sidebar").classList.toggle("show");
                });
            }
        });
    </script>
</body>

</html>