<%@page import="java.util.ArrayList"%>
<%@page import="com.service.dem.Item"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Items List</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial, sans-serif;
}

body{
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:flex-start;
    padding:25px;
    background: linear-gradient(135deg,#0f172a,#1e293b,#312e81);
    overflow-x:hidden;
}

.container{
    width:100%;
    max-width:1200px;
    background: rgba(255,255,255,0.08);
    border:1px solid rgba(255,255,255,0.15);
    backdrop-filter: blur(15px);
    -webkit-backdrop-filter: blur(15px);
    border-radius:25px;
    padding:35px;
    box-shadow: 0 8px 32px rgba(0,0,0,0.35),
                inset 0 1px 0 rgba(255,255,255,0.1);
}

.title{
    text-align:center;
    color:white;
    margin-bottom:30px;
    font-size:38px;
    font-weight:bold;
    letter-spacing:1px;
}

/* ================= FORM ================= */

.add-form{
    display:grid;
    grid-template-columns: repeat(auto-fit,minmax(220px,1fr));
    gap:18px;
    margin-bottom:35px;
    padding:22px;
    background: rgba(255,255,255,0.05);
    border:1px solid rgba(255,255,255,0.1);
    border-radius:18px;
}

.form-group{
    display:flex;
    flex-direction:column;
    gap:8px;
}

.form-group label{
    color:#cbd5e1;
    font-size:14px;
    font-weight:bold;
}

.form-group input{
    width:100%;
    padding:13px;
    background: rgba(255,255,255,0.07);
    border:1px solid rgba(255,255,255,0.15);
    border-radius:10px;
    color:white;
    font-size:15px;
    outline:none;
    transition:0.3s;
}

.form-group input:focus{
    border-color:#3b82f6;
    background: rgba(255,255,255,0.12);
    box-shadow:0 0 10px rgba(59,130,246,0.3);
}

.btn{
    border:none;
    padding:11px 18px;
    border-radius:12px;
    cursor:pointer;
    font-size:14px;
    font-weight:bold;
    transition:0.3s;
}

.add-btn{
    background: linear-gradient(135deg,#10b981,#059669);
    color:white;
    align-self:end;
    height:48px;
}

.add-btn:hover{
    transform:translateY(-2px);
    box-shadow:0 5px 15px rgba(16,185,129,0.4);
}

/* ================= TABLE ================= */

.table-wrapper{
    width:100%;
    overflow-x:auto;
    border-radius:18px;
}

table{
    width:100%;
    min-width:750px;
    border-collapse:collapse;
    overflow:hidden;
}

th{
    background: rgba(255,255,255,0.15);
    color:#fff;
    padding:18px;
    font-size:17px;
    text-transform:uppercase;
    letter-spacing:1px;
    white-space:nowrap;
}

td{
    padding:16px;
    text-align:center;
    color:#f1f5f9;
    border-bottom:1px solid rgba(255,255,255,0.08);
    transition:0.3s;
    white-space:nowrap;
}

tr:hover td{
    background: rgba(255,255,255,0.08);
}

.actions{
    display:flex;
    justify-content:center;
    gap:10px;
    flex-wrap:wrap;
}

.delete-btn{
    background: linear-gradient(135deg,#ef4444,#dc2626);
    color:white;
}

.delete-btn:hover{
    transform:translateY(-2px);
    box-shadow:0 5px 15px rgba(239,68,68,0.4);
}

.update-btn{
    background: linear-gradient(135deg,#3b82f6,#2563eb);
    color:white;
}

.update-btn:hover{
    transform:translateY(-2px);
    box-shadow:0 5px 15px rgba(59,130,246,0.4);
}

/* ================= RESPONSIVE ================= */

@media(max-width:768px){

    body{
        padding:15px;
    }

    .container{
        padding:20px;
        border-radius:20px;
    }

    .title{
        font-size:28px;
        margin-bottom:22px;
    }

    .add-form{
        grid-template-columns:1fr;
        padding:18px;
    }

    .add-btn{
        width:100%;
    }

    table{
        min-width:650px;
    }

    th{
        font-size:14px;
        padding:14px;
    }

    td{
        font-size:13px;
        padding:14px;
    }

    .btn{
        width:100%;
    }

    .actions{
        flex-direction:column;
    }
}

@media(max-width:480px){

    .title{
        font-size:24px;
    }

    .form-group input{
        padding:11px;
        font-size:14px;
    }

    th,td{
        padding:12px;
    }
}
</style>
</head>

<body>

<%
	ArrayList<Item> items = (ArrayList<Item>) session.getAttribute("myItemsList");

	if (items == null){
		items = new ArrayList<Item>();
	}

	String deleteId = request.getParameter("deleteId");

	if (deleteId != null){
		for (int i = 0; i < items.size(); i++) {
			if (items.get(i).getId().equals(deleteId)) {
				items.remove(i);
				break;
			}
		}
		session.setAttribute("myItemsList", items);
	}

	String id = request.getParameter("id");
	String desc = request.getParameter("description");
	String issueDate = request.getParameter("issueDate");
	String expiryDate = request.getParameter("expiryDate");

	if (id != null && !id.trim().isEmpty()){
		Item item = new Item(id, desc, issueDate, expiryDate);
		items.add(item);
		session.setAttribute("myItemsList", items);
	}
%>

<div class="container">

    <h1 class="title">Items List</h1>

    <form class="add-form" action="" method="POST">

        <div class="form-group">
            <label>ID</label>
            <input type="text" name="id" required>
        </div>

        <div class="form-group">
            <label>Description</label>
            <input type="text" name="description" required>
        </div>

        <div class="form-group">
            <label>Issue Date</label>
            <input type="date" name="issueDate" required>
        </div>

        <div class="form-group">
            <label>Expiry Date</label>
            <input type="date" name="expiryDate" required>
        </div>

        <button type="submit" class="btn add-btn">
            Add Item
        </button>

    </form>

    <div class="table-wrapper">

        <table>

            <tr>
                <th>ID</th>
                <th>Description</th>
                <th>Issue Date</th>
                <th>Expiry Date</th>
                <th>Actions</th>
            </tr>

            <%
            for(Item it : items){

            	out.print("<tr>");

            	out.print("<td>" + it.getId() + "</td>");
            	out.print("<td>" + it.getDescription() + "</td>");
            	out.print("<td>" + it.getIssueDate() + "</td>");
            	out.print("<td>" + it.getExpiryDate() + "</td>");

            	out.print("<td>");
            	out.print("<div class='actions'>");

            	out.print("<a href='?deleteId=" + it.getId() + "'>");
            	out.print("<button class='btn delete-btn'>Delete</button>");
            	out.print("</a>");

            	out.print("<a href='/first-project/item/form.jsp'>");
            	out.print("<button class='btn update-btn'>Update</button>");
            	out.print("</a>");

            	out.print("</div>");
            	out.print("</td>");

            	out.print("</tr>");
            }
            %>

        </table>

    </div>

</div>

</body>
</html>