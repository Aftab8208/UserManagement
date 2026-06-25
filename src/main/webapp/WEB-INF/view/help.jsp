<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Help & System Documentation</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-slate-950 text-slate-100 min-h-screen flex flex-col font-sans">

    <nav class="bg-slate-900/80 border-b border-slate-800/60 sticky top-0 backdrop-blur-md z-50">
        <div class="max-w-7xl mx-auto px-6 h-16 flex justify-between items-center">
            <a href="home" class="text-lg font-black tracking-widest text-indigo-400">IDENTITY.PORTAL</a>
            <div class="flex items-center gap-2">
                <a href="home" class="text-xs font-semibold px-3 py-2 rounded-lg text-slate-300 hover:bg-slate-800 transition">Home</a>
                <a href="register" class="text-xs font-semibold px-3 py-2 rounded-lg text-slate-300 hover:bg-slate-800 transition">Register</a>
                <a href="about" class="text-xs font-semibold px-3 py-2 rounded-lg text-slate-300 hover:bg-slate-800 transition">About Us</a>
                <a href="help" class="text-xs font-semibold px-3 py-2 rounded-lg bg-indigo-600 text-white transition">Help</a>
            </div>
        </div>
    </nav>

    <main class="max-w-3xl mx-auto px-6 py-12 flex-1">
        <div class="mb-8">
            <h1 class="text-2xl font-black tracking-tight text-white">Terminal Support Matrix</h1>
            <p class="text-xs text-slate-400 mt-1">Review guidelines to authorize commands on account nodes.</p>
        </div>

        <div class="space-y-4">
            <div class="bg-slate-900 border border-slate-800 p-5 rounded-2xl">
                <h3 class="text-sm font-bold text-indigo-400 mb-2">How do I access my information node?</h3>
                <p class="text-xs text-slate-400 leading-relaxed">
                    Navigate to the Home page, provide your unique User Access Key ID along with your password secret, and click 'Verify Identity Token'. Your HTTP Session context will initialize automatically.
                </p>
            </div>

            <div class="bg-slate-900 border border-slate-800 p-5 rounded-2xl">
                <h3 class="text-sm font-bold text-amber-400 mb-2">What restrictions apply to standard User accounts?</h3>
                <p class="text-xs text-slate-400 leading-relaxed">
                    Standard users only possess clearance to view, alter parameters on, or delete their individual personal object record. Accessing alternate index arrays or targeting a distinct record explicitly triggers dashboard boundaries.
                </p>
            </div>

            <div class="bg-slate-900 border border-slate-800 p-5 rounded-2xl">
                <h3 class="text-sm font-bold text-purple-400 mb-2">How do Administrators execute management updates?</h3>
                <p class="text-xs text-slate-400 leading-relaxed">
                    Logging in using a recognized administrator key redirects the connection directly to the System Registry Directory dashboard view. From here, global lists populate, granting direct operational access links to alter or drop mapping fields seamlessly.
                </p>
            </div>
        </div>
    </main>
</body>
</html>