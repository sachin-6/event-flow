<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${param.title} | EventFlow</title>
    
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Bootstrap Icons CSS -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.8.1/font/bootstrap-icons.css">
    
    <!-- Google Font (Poppins) -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    
    <!-- Custom CSS for a Vibrant & Illustrated Theme -->
    <style>
        :root {
            --bg-color: #f4f7f6;
            --primary-color: #ffffff;
            --border-color: #e0e0e0;
            --accent-primary: #6f42c1; /* Vibrant Purple */
            --accent-secondary: #17a2b8; /* Cool Teal */
            --font-color: #343a40;
            --font-family: 'Poppins', sans-serif;
            --shadow: 0 8px 25px rgba(0,0,0,0.1);
            --border-radius: 12px;
        }

        body { 
            background-color: #0f172a; /* Dark blue fallback color */
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='100%25' height='100%25' viewBox='0 0 1200 800'%3E%3Cdefs%3E%3CradialGradient id='a' cx='0' cy='800' r='800' gradientUnits='userSpaceOnUse'%3E%3Cstop offset='0' stop-color='%230f172a'/%3E%3Cstop offset='1' stop-color='%230f172a' stop-opacity='0'/%3E%3C/radialGradient%3E%3CradialGradient id='b' cx='1200' cy='800' r='800' gradientUnits='userSpaceOnUse'%3E%3Cstop offset='0' stop-color='%231e293b'/%3E%3Cstop offset='1' stop-color='%231e293b' stop-opacity='0'/%3E%3C/radialGradient%3E%3CradialGradient id='c' cx='600' cy='0' r='600' gradientUnits='userSpaceOnUse'%3E%3Cstop offset='0' stop-color='%23334155'/%3E%3Cstop offset='1' stop-color='%23334155' stop-opacity='0'/%3E%3C/radialGradient%3E%3CradialGradient id='d' cx='600' cy='800' r='600' gradientUnits='userSpaceOnUse'%3E%3Cstop offset='0' stop-color='%23020617'/%3E%3Cstop offset='1' stop-color='%23020617' stop-opacity='0'/%3E%3C/radialGradient%3E%3CradialGradient id='e' cx='0' cy='0' r='800' gradientUnits='userSpaceOnUse'%3E%3Cstop offset='0' stop-color='%23475569'/%3E%3Cstop offset='1' stop-color='%23475569' stop-opacity='0'/%3E%3C/radialGradient%3E%3CradialGradient id='f' cx='1200' cy='0' r='800' gradientUnits='userSpaceOnUse'%3E%3Cstop offset='0' stop-color='%230f172a'/%3E%3Cstop offset='1' stop-color='%230f172a' stop-opacity='0'/%3E%3C/defs%3E%3Crect fill='url(%23a)' width='1200' height='800'/%3E%3Crect fill='url(%23b)' width='1200' height='800'/%3E%3Crect fill='url(%23c)' width='1200' height='800'/%3E%3Crect fill='url(%23d)' width='1200' height='800'/%3E%3Crect fill='url(%23e)' width='1200' height='800'/%3E%3Crect fill='url(%23f)' width='1200' height='800'/%3E%3C/svg%3E");
            background-attachment: fixed;
            background-size: cover;
            color: var(--font-color);
            font-family: var(--font-family);
        }
        
        .body-login {
            background-color: #f0f2ff;
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 1440 320'%3E%3Cpath fill='%23d4d9ff' fill-opacity='1' d='M0,192L48,176C96,160,192,128,288,133.3C384,139,480,181,576,186.7C672,192,768,160,864,133.3C960,107,1056,85,1152,96C1248,107,1344,149,1392,170.7L1440,192L1440,320L1392,320C1344,320,1248,320,1152,320C1056,320,960,320,864,320C768,320,672,320,576,320C480,320,384,320,288,320C192,320,96,320,48,320L0,320Z'%3E%3C/path%3E%3C/svg%3E");
            background-position: bottom;
            background-repeat: no-repeat;
            background-size: cover;
            display: flex;
            align-items: center;
            justify-content: center;
            min-height: 100vh;
            flex-direction: column;
        }

        .navbar {
            background-color: rgba(255,255,255,0.8);
            backdrop-filter: blur(10px);
            border-bottom: 1px solid var(--border-color);
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
        }
        .navbar-brand, .navbar-text {
            color: var(--font-color) !important;
            font-weight: 600;
        }

        .card {
            background-color: var(--primary-color);
            border: none;
            border-radius: var(--border-radius);
            box-shadow: var(--shadow);
            transition: all .3s ease;
        }
        /* ** NEW: Style for clickable cards ** */
        a.card-link {
            text-decoration: none;
            color: inherit;
            display: block;
            height: 100%;
        }
        a.card-link .card {
            transition: all .3s ease;
        }
        a.card-link:hover .card {
            transform: translateY(-8px);
            box-shadow: 0 12px 30px rgba(0,0,0,0.12);
        }
        
        .login-card {
            max-width: 450px;
            width: 100%;
        }
        
        .card-header, .card-footer {
            background-color: transparent;
            border-color: var(--border-color);
        }
        .card-title { font-weight: 700; color: var(--font-color); }

        .btn-primary {
            font-weight: 600;
            padding: 10px 20px;
            border-radius: 8px;
            background-image: linear-gradient(45deg, var(--accent-secondary), var(--accent-primary));
            border: none;
            transition: all .3s ease;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }
        .btn-primary:hover {
            transform: scale(1.05);
            box-shadow: 0 6px 20px rgba(0,0,0,0.15);
        }
        
        .form-control {
            background-color: #f8f9fa;
            border: 1px solid #dee2e6;
            padding: 10px;
            border-radius: 8px;
        }
        .form-control:focus {
            background-color: var(--primary-color);
            border-color: var(--accent-primary);
            box-shadow: 0 0 0 0.25rem rgba(111, 66, 193, 0.25);
        }

        .table {
            background-color: var(--primary-color);
            border-radius: var(--border-radius);
            overflow: hidden;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
        }
        .table thead {
             background-color: #f1f3f5;
        }
        
        .alert { border-radius: 8px; }

        a { color: var(--accent-primary); font-weight: 500; text-decoration: none; }
        a:hover { color: var(--accent-secondary); }
    </style>
</head>

