<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Portal System Registration</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-slate-950 text-slate-100 min-h-screen flex flex-col font-sans">

    <nav class="bg-slate-900/80 border-b border-slate-800/60 sticky top-0 backdrop-blur-md z-50">
        <div class="max-w-7xl mx-auto px-6 h-16 flex justify-between items-center">
            <a href="home" class="text-lg font-black tracking-widest text-indigo-400">IDENTITY.PORTAL</a>
            <div class="flex items-center gap-2">
                <a href="home" class="text-xs font-semibold px-3 py-2 rounded-lg text-slate-300 hover:bg-slate-800 transition">Home</a>
                <a href="register" class="text-xs font-semibold px-3 py-2 rounded-lg bg-indigo-600 text-white transition">Register</a>
                <a href="about" class="text-xs font-semibold px-3 py-2 rounded-lg text-slate-300 hover:bg-slate-800 transition">About Us</a>
                <a href="help" class="text-xs font-semibold px-3 py-2 rounded-lg text-slate-300 hover:bg-slate-800 transition">Help</a>
            </div>
        </div>
    </nav>

    <div class="flex-1 flex items-center justify-center my-10 px-4">
        <div class="max-w-md w-full">
            <div class="bg-slate-900 border border-slate-800 rounded-3xl p-8 shadow-2xl">
                <h2 class="text-2xl font-black text-white tracking-tight mb-2 text-center">Create Directory Profile</h2>
                <p class="text-xs text-slate-400 text-center mb-6">Register your structural identity metadata keys safely.</p>

                <form action="saveUser" method="POST" class="space-y-4">
                    <div>
                        <label class="block text-xs font-bold text-slate-400 uppercase tracking-wider mb-2">Unique Access Key ID</label>
                        <input type="text" name="userId" required placeholder="e.g., user03" class="w-full bg-slate-950 border border-slate-800 rounded-xl px-4 py-3 text-sm text-white focus:outline-none focus:border-indigo-500 transition">
                    </div>
                    <div>
                        <label class="block text-xs font-bold text-slate-400 uppercase tracking-wider mb-2">Legal Account Username</label>
                        <input type="text" name="username" required placeholder="First and Last Name" class="w-full bg-slate-950 border border-slate-800 rounded-xl px-4 py-3 text-sm text-white focus:outline-none focus:border-indigo-500 transition">
                    </div>
                    <div>
                        <label class="block text-xs font-bold text-slate-400 uppercase tracking-wider mb-2">Primary Mailing Address</label>
                        <textarea name="address" required placeholder="Street address information..." rows="2" class="w-full bg-slate-950 border border-slate-800 rounded-xl px-4 py-3 text-sm text-white focus:outline-none focus:border-indigo-500 transition"></textarea>
                    </div>
                    <div>
                        <label class="block text-xs font-bold text-slate-400 uppercase tracking-wider mb-2">10-Digit Mobile Sequence</label>
                        <input type="tel" name="mobno" pattern="[0-9]{10}" required placeholder="9123456789" class="w-full bg-slate-950 border border-slate-800 rounded-xl px-4 py-3 text-sm text-white focus:outline-none focus:border-indigo-500 transition">
                    </div>
                    <div>
                        <label class="block text-xs font-bold text-slate-400 uppercase tracking-wider mb-2">Secure Gateway Passkey</label>
                        <input type="password" name="password" required placeholder="••••••••" class="w-full bg-slate-950 border border-slate-800 rounded-xl px-4 py-3 text-sm text-white focus:outline-none focus:border-indigo-500 transition">
                    </div>

                    <button type="submit" class="w-full bg-emerald-600 hover:bg-emerald-500 font-bold py-3.5 px-4 rounded-xl shadow-lg transition text-sm mt-2">
                        Commit Registration
                    </button>
                </form>

                <c:if test="${not empty successMessage}">
                    <div class="mt-4 p-3 bg-emerald-500/10 border border-emerald-500/20 text-emerald-400 rounded-xl text-center text-xs font-semibold">
                        ${successMessage}
                    </div>
                </c:if>
                <c:if test="${not empty errorMessage}">
                    <div class="mt-4 p-3 bg-rose-500/10 border border-rose-500/20 text-rose-400 rounded-xl text-center text-xs font-semibold">
                        ${errorMessage}
                    </div>
                </c:if>
            </div>
        </div>
    </div>
</body>
</html>