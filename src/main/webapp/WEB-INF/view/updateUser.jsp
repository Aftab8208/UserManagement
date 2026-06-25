<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Modify Parameters</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-slate-950 text-slate-100 min-h-screen flex items-center justify-center font-sans">
    <div class="max-w-md w-full mx-4">
        <div class="bg-slate-900 border border-slate-800 rounded-3xl p-8 shadow-2xl">
            <div class="mb-6">
                <a href="dashboard" class="text-xs text-indigo-400 hover:text-indigo-300">&larr; Abort & Return</a>
                <h2 class="text-2xl font-black text-white mt-2">Update Fields</h2>
            </div>
            <form action="executeUpdate" method="POST" class="space-y-4">
                <input type="hidden" name="userId" value="${targetUser.userId}">
                <div>
                    <label class="block text-xs font-bold text-slate-400 uppercase tracking-wider mb-2">User Key ID</label>
                    <input type="text" value="${targetUser.userId}" disabled class="w-full bg-slate-950/50 border border-slate-800 rounded-xl px-4 py-3 text-sm text-slate-500 cursor-not-allowed">
                </div>
                <div>
                    <label class="block text-xs font-bold text-slate-400 uppercase tracking-wider mb-2">Display Name</label>
                    <input type="text" name="username" value="${targetUser.username}" required class="w-full bg-slate-950 border border-slate-800 rounded-xl px-4 py-3 text-sm text-white focus:outline-none focus:border-indigo-500 transition">
                </div>
                <div>
                    <label class="block text-xs font-bold text-slate-400 uppercase tracking-wider mb-2">Address Meta String</label>
                    <textarea name="address" required rows="2" class="w-full bg-slate-950 border border-slate-800 rounded-xl px-4 py-3 text-sm text-white focus:outline-none focus:border-indigo-500 transition">${targetUser.address}</textarea>
                </div>
                <div>
                    <label class="block text-xs font-bold text-slate-400 uppercase tracking-wider mb-2">Mobile String</label>
                    <input type="tel" name="mobno" pattern="[0-9]{10}" value="${targetUser.mobno}" required class="w-full bg-slate-950 border border-slate-800 rounded-xl px-4 py-3 text-sm text-white focus:outline-none focus:border-indigo-500 transition">
                </div>
                <button type="submit" class="w-full bg-amber-600 hover:bg-amber-500 font-bold py-3.5 px-4 rounded-xl shadow-lg transition mt-4 text-xs tracking-wider uppercase">
                    Save Changes
                </button>
            </form>
        </div>
    </div>
</body>
</html>