<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>About Us - System Mission</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-slate-950 text-slate-100 min-h-screen flex flex-col font-sans">

    <nav class="bg-slate-900/80 border-b border-slate-800/60 sticky top-0 backdrop-blur-md z-50">
        <div class="max-w-7xl mx-auto px-6 h-16 flex justify-between items-center">
            <a href="home" class="text-lg font-black tracking-widest text-indigo-400">IDENTITY.PORTAL</a>
            <div class="flex items-center gap-2">
                <a href="home" class="text-xs font-semibold px-3 py-2 rounded-lg text-slate-300 hover:bg-slate-800 transition">Home</a>
                <a href="register" class="text-xs font-semibold px-3 py-2 rounded-lg text-slate-300 hover:bg-slate-800 transition">Register</a>
                <a href="about" class="text-xs font-semibold px-3 py-2 rounded-lg bg-indigo-600 text-white transition">About Us</a>
                <a href="help" class="text-xs font-semibold px-3 py-2 rounded-lg text-slate-300 hover:bg-slate-800 transition">Help</a>
            </div>
        </div>
    </nav>

    <main class="max-w-3xl mx-auto px-6 py-16 flex-1 flex flex-col justify-center">
        <div class="bg-slate-900 border border-slate-800 p-8 rounded-3xl shadow-xl">
            <span class="text-xs font-bold text-indigo-400 tracking-widest uppercase">System Overview</span>
            <h1 class="text-3xl font-black text-white tracking-tight mt-2 mb-4">Role-Based Directory Clusters</h1>
            <p class="text-sm text-slate-400 leading-relaxed mb-4">
                IDENTITY.PORTAL is a data isolation layer developed natively with the Java Spring Web MVC Framework and continuous Spring JDBC persistent pipelines.
            </p>
            <p class="text-sm text-slate-400 leading-relaxed mb-6">
                Our strict security parameters partition dashboard visibility. Regular users run standard CRUD mutations isolated exclusively to their authenticated login key tokens, while higher administrative tiers inherit system-wide structural master clearance over active schemas.
            </p>
            <div class="grid grid-cols-2 gap-4 pt-4 border-t border-slate-800/60 text-center">
                <div class="bg-slate-950 p-4 rounded-xl border border-slate-800/40">
                    <div class="text-xl font-bold text-white">100%</div>
                    <div class="text-[10px] uppercase font-bold text-slate-500 mt-1">Data Isolation</div>
                </div>
                <div class="bg-slate-950 p-4 rounded-xl border border-slate-800/40">
                    <div class="text-xl font-bold text-white">MySQL 8+</div>
                    <div class="text-[10px] uppercase font-bold text-slate-500 mt-1">Relational Mapping</div>
                </div>
            </div>
        </div>
    </main>
</body>
</html>