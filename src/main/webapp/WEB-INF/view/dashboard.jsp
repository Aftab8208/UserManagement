<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Command Console</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-slate-950 text-slate-100 min-h-screen font-sans">
    <nav class="bg-slate-900/80 border-b border-slate-800/60 sticky top-0 backdrop-blur-md z-50">
        <div class="max-w-7xl mx-auto px-6 h-16 flex justify-between items-center">
            <span class="text-lg font-black tracking-widest text-indigo-400">CORE.CONSOLE</span>
            <div class="flex items-center gap-4">
                <span class="text-xs font-bold bg-slate-800 px-3 py-1.5 rounded-lg text-slate-300 border border-slate-700/50">
                    User: <c:out value="${loggedInUser.username}"/> [${userRole}]
                </span>
                <a href="logout" class="text-xs bg-slate-800 text-slate-400 border border-slate-700 px-3 py-1.5 rounded-lg font-bold hover:bg-rose-600 hover:text-white transition">Disconnect</a>
            </div>
        </div>
    </nav>

    <main class="max-w-7xl mx-auto px-6 py-12">
        <c:choose>
            <c:when test="${userRole == 'ADMIN'}">
                <div class="mb-6">
                    <h2 class="text-2xl font-extrabold tracking-tight">System Registry Directory</h2>
                    <p class="text-xs text-slate-400 mt-1">Global administrative management privileges verified.</p>
                </div>
                <div class="bg-slate-900 border border-slate-800 rounded-2xl overflow-hidden shadow-2xl">
                    <table class="w-full text-left border-collapse">
                        <thead>
                            <tr class="bg-slate-950/50 border-b border-slate-800 text-slate-400 uppercase text-xs font-bold tracking-wider">
                                <th class="px-6 py-4">ID Key</th>
                                <th class="px-6 py-4">Username</th>
                                <th class="px-6 py-4">Address Matrix</th>
                                <th class="px-6 py-4">Mobile Mapping</th>
                                <th class="px-6 py-4">Access Security</th>
                                <th class="px-6 py-4 text-right">Mutations</th>
                            </tr>
                        </thead>
                        <tbody class="divide-y divide-slate-800 text-sm text-slate-300">
                            <c:forEach var="u" items="${allUsers}">
                                <tr class="hover:bg-slate-800/40 transition">
                                    <td class="px-6 py-4 font-mono font-medium text-indigo-400">${u.userId}</td>
                                    <td class="px-6 py-4 text-white font-semibold">${u.username}</td>
                                    <td class="px-6 py-4 max-w-xs truncate text-slate-400">${u.address}</td>
                                    <td class="px-6 py-4 font-mono text-xs">${u.mobno}</td>
                                    <td class="px-6 py-4"><span class="px-2 py-0.5 text-xs font-bold rounded ${u.role == 'ADMIN' ? 'bg-purple-500/10 text-purple-400' : 'bg-blue-500/10 text-blue-400'}">${u.role}</span></td>
                                    <td class="px-6 py-4 text-right space-x-3 font-semibold text-xs">
                                        <a href="searchForUpdate?searchId=${u.userId}" class="text-amber-400 hover:text-amber-300">Update</a>
                                        <form action="executeDelete" method="POST" class="inline" onsubmit="return confirm('Confirm data deletion?');">
                                            <input type="hidden" name="userId" value="${u.userId}">
                                            <button type="submit" class="text-rose-400 hover:text-rose-300">Delete</button>
                                        </form>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:when>

            <c:otherwise>
                <div class="max-w-xl mx-auto">
                    <div class="bg-slate-900 border border-slate-800 rounded-3xl p-8 shadow-2xl">
                        <div class="flex items-center gap-3 border-b border-slate-800/80 pb-6 mb-6">
                            <h2 class="text-lg font-bold text-white">Protected Account Profile</h2>
                        </div>
                        <div class="space-y-4 mb-8">
                            <div class="flex justify-between py-2 border-b border-slate-800/30">
                                <span class="text-xs font-semibold text-slate-400 uppercase">Profile Account ID</span>
                                <span class="text-sm font-mono text-indigo-400"><c:out value="${loggedInUser.userId}"/></span>
                            </div>
                            <div class="flex justify-between py-2 border-b border-slate-800/30">
                                <span class="text-xs font-semibold text-slate-400 uppercase">Username</span>
                                <span class="text-sm text-white font-medium"><c:out value="${loggedInUser.username}"/></span>
                            </div>
                            <div class="flex justify-between py-2 border-b border-slate-800/30">
                                <span class="text-xs font-semibold text-slate-400 uppercase">Mailing Node</span>
                                <span class="text-sm text-slate-300"><c:out value="${loggedInUser.address}"/></span>
                            </div>
                            <div class="flex justify-between py-2">
                                <span class="text-xs font-semibold text-slate-400 uppercase">Mobile Vector</span>
                                <span class="text-sm font-mono text-slate-300"><c:out value="${loggedInUser.mobno}"/></span>
                            </div>
                        </div>
                        <div class="flex gap-3 pt-4 border-t border-slate-800/50">
                            <a href="searchForUpdate?searchId=${loggedInUser.userId}" class="flex-1 text-center bg-indigo-600 hover:bg-indigo-500 text-white font-bold py-3 px-4 rounded-xl text-xs transition">Modify Profile</a>
                            <form action="executeDelete" method="POST" class="flex-1" onsubmit="return confirm('Delete your user node registration permanently?');">
                                <input type="hidden" name="userId" value="${loggedInUser.userId}">
                                <button type="submit" class="w-full bg-slate-950 border border-slate-800 text-rose-400 hover:bg-rose-500/10 font-bold py-3 px-4 rounded-xl text-xs transition">Self-Delete Account</button>
                            </form>
                        </div>
                    </div>
                </div>
            </c:otherwise>
        </c:choose>
    </main>
</body>
</html>