<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Product Inventory</title>
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #dfe9f3, #ffffff);
            margin: 0;
            padding: 0;
        }

        h2 {
            text-align: center;
            color: #333;
            margin-top: 25px;
            text-shadow: 1px 1px #ddd;
        }

        .top-bar {
            width: 90%;
            margin: 20px auto;
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 10px;
        }

        .search-box {
            padding: 8px 12px;
            border-radius: 20px;
            border: 1px solid #ccc;
            width: 250px;
            transition: all 0.3s ease-in-out;
        }

        .search-box:focus {
            border-color: #007BFF;
            box-shadow: 0 0 5px rgba(0,123,255,0.3);
            outline: none;
            width: 280px;
        }

        table {
            width: 90%;
            margin: 20px auto;
            border-collapse: collapse;
            background: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 3px 15px rgba(0,0,0,0.1);
            animation: fadeIn 0.8s ease-in-out;
        }

        th, td {
            padding: 12px;
            border-bottom: 1px solid #eee;
            text-align: center;
        }

        th {
            background-color: #007BFF;
            color: white;
        }

        tr:hover {
            background-color: #f1f7ff;
            transition: 0.3s;
        }

        .btn {
            border: none;
            color: white;
            padding: 8px 15px;
            border-radius: 25px;
            cursor: pointer;
            transition: all 0.3s ease;
            font-size: 14px;
        }

        .edit-btn {
            background-color: #4CAF50;
        }

        .edit-btn:hover {
            background-color: #43a047;
            transform: scale(1.05);
        }

        .delete-btn {
            background-color: #f44336;
        }

        .delete-btn:hover {
            background-color: #d32f2f;
            transform: scale(1.05);
        }

        .add-btn {
            background-color: #007BFF;
            display: block;
            margin: 30px auto;
            padding: 10px 25px;
            border-radius: 30px;
            transition: all 0.3s;
            font-weight: bold;
        }

        .add-btn:hover {
            background-color: #0056b3;
            transform: scale(1.05);
        }

        .success {
            background-color: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
            padding: 10px;
            border-radius: 5px;
            width: 80%;
            margin: 10px auto;
            text-align: center;
            display: none;
            animation: fadeIn 1s;
        }

        .no-results {
            text-align: center;
            color: #555;
            font-size: 18px;
            margin-top: 30px;
            font-weight: bold;
        }

        @keyframes fadeIn {
            from {opacity: 0; transform: translateY(20px);}
            to {opacity: 1; transform: translateY(0);}
        }
    </style>

    <script>
        function confirmDelete(id) {
            if (confirm("Are you sure you want to delete this product?")) {
                window.location.href = "/admin/products/delete/" + id;
            }
        }

        window.onload = function() {
            const urlParams = new URLSearchParams(window.location.search);
            if (urlParams.get("deleted") === "true") {
                document.getElementById("successMsg").style.display = "block";
            }
        }
    </script>
</head>
<body>

<h2>🛍️ Product Inventory Dashboard</h2>

<div id="successMsg" class="success">✅ Product deleted successfully!</div>

<!-- 🔍 Search Bar (Top Section) -->
<div class="top-bar">
    <form action="/admin/products/search" method="get">
        <input type="text" name="keyword" value="${keyword}" class="search-box" placeholder="Search by name or category" required>
        <button type="submit" class="btn edit-btn">Search</button>
        <a href="/admin/products"><button type="button" class="btn delete-btn">Reset</button></a>
    </form>
</div>

<!-- 🧾 Product Table -->
<c:if test="${not empty products}">
    <table>
        <thead>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Category</th>
            <th>Quantity</th>
            <th>Price</th>
            <th>Action</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="p" items="${products}">
            <tr>
                <td>${p.id}</td>
                <td>${p.name}</td>
                <td>${p.category}</td>
                <td>${p.quantity}</td>
                <td>₹${p.price}</td>
                <td>
                    <a href="/admin/products/edit/${p.id}">
                        <button class="btn edit-btn">Edit</button>
                    </a>
                    <button class="btn delete-btn" onclick="confirmDelete(${p.id})">Delete</button>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</c:if>

<!-- ❌ No Results Message -->
<c:if test="${noResults}">
    <div class="no-results">No products found for "<b>${keyword}</b>"</div>
</c:if>

<!-- ➕ Add Product Button (Bottom Section) -->
<a href="/admin/products/add">
    <button class="btn add-btn">➕ Add New Product</button>
</a>

</body>
</html>
