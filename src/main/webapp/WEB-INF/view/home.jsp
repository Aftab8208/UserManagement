<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Identity Portal - Gateway</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-slate-950 text-slate-100 min-h-screen flex flex-col font-sans antialiased">

    <nav class="bg-slate-900/80 border-b border-slate-800/60 sticky top-0 backdrop-blur-md z-50">
        <div class="max-w-7xl mx-auto px-6 h-16 flex justify-between items-center">
            <a href="home" class="text-lg font-black tracking-widest text-indigo-400">IDENTITY.PORTAL</a>
            <div class="flex items-center gap-2">
                <a href="home" class="text-xs font-semibold px-3 py-2 rounded-lg bg-indigo-600 text-white transition">Home</a>
                <a href="register" class="text-xs font-semibold px-3 py-2 rounded-lg text-slate-300 hover:bg-slate-800 transition">Register</a>
                <a href="about" class="text-xs font-semibold px-3 py-2 rounded-lg text-slate-300 hover:bg-slate-800 transition">About Us</a>
                <a href="help" class="text-xs font-semibold px-3 py-2 rounded-lg text-slate-300 hover:bg-slate-800 transition">Help</a>
            </div>
        </div>
    </nav>

    <div class="flex-1 flex items-center justify-center my-10">
        <div class="max-w-md w-full mx-4">
            <div class="bg-slate-900 border border-slate-800/80 rounded-3xl p-8 shadow-2xl relative overflow-hidden">
                <div class="absolute top-0 left-0 w-full h-1.5 bg-gradient-to-r from-indigo-500 via-purple-500 to-pink-500"></div>
                <div class="text-center mb-8">
                    <h1 class="text-2xl font-black tracking-wider text-white">PORTAL SECURE SIGN-IN</h1>
                    <p class="text-xs text-slate-400 mt-1">Provide cryptography credentials to access system nodes.</p>
                </div>
                <form action="login" method="POST" class="space-y-5">
                    <div>
                        <label class="block text-xs font-bold text-slate-400 uppercase tracking-widest mb-2">User Access Key ID</label>
                        <input type="text" name="userId" required placeholder="e.g., user01" class="w-full bg-slate-950 border border-slate-800 rounded-xl px-4 py-3.5 text-sm text-white focus:outline-none focus:border-indigo-500 transition">
                    </div>
                    <div>
                        <label class="block text-xs font-bold text-slate-400 uppercase tracking-widest mb-2">Secure Passkey</label>
                        <input type="password" name="password" required placeholder="••••••••" class="w-full bg-slate-950 border border-slate-800 rounded-xl px-4 py-3.5 text-sm text-white focus:outline-none focus:border-indigo-500 transition">
                    </div>
                    <button type="submit" class="w-full bg-indigo-600 hover:bg-indigo-500 font-bold py-3.5 px-4 rounded-xl shadow-lg shadow-indigo-600/20 transition text-sm tracking-wide mt-2">
                        Verify Identity Token
                    </button>
                </form>

                <div class="text-center mt-6">
                    <p class="text-xs text-slate-400">Don't have an active account yet? <a href="register" class="text-indigo-400 hover:underline font-semibold">Create one here &rarr;</a></p>
                </div>

                <c:if test="${not empty loginError}">
                    <div class="mt-4 p-3 bg-rose-500/10 border border-rose-500/20 text-rose-400 rounded-xl text-center text-xs font-semibold">
                        ${loginError}
                    </div>
                </c:if>
            </div>
        </div>
    </div>
</body>
</html>