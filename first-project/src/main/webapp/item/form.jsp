<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Document Form</title>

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
    align-items:center;
    
    background: linear-gradient(135deg,#0f172a,#1e293b,#312e81);
    padding:20px;
}

/* Glass Form */

form{
    width:100%;
    max-width:500px;

    background: rgba(255,255,255,0.08);
    border:1px solid rgba(255,255,255,0.15);

    backdrop-filter: blur(15px);
    -webkit-backdrop-filter: blur(15px);

    border-radius:25px;
    padding:40px;

    box-shadow:
        0 8px 32px rgba(0,0,0,0.35),
        inset 0 1px 0 rgba(255,255,255,0.1);
}

/* Title */

form h2{
    text-align:center;
    color:white;
    margin-bottom:30px;
    font-size:32px;
    letter-spacing:1px;
}

/* Input Group */

.input-box{
    margin-bottom:22px;
}

.input-box label{
    display:block;
    margin-bottom:8px;
    color:#e2e8f0;
    font-size:15px;
    font-weight:bold;
}

/* Inputs */

.input-box input,
.input-box textarea{
    width:100%;
    padding:14px 16px;

    border:none;
    outline:none;

    border-radius:14px;

    background: rgba(255,255,255,0.12);
    color:white;

    font-size:15px;

    transition:0.3s;
}

/* Placeholder */

.input-box input::placeholder,
.input-box textarea::placeholder{
    color:#cbd5e1;
}

/* Focus Effect */

.input-box input:focus,
.input-box textarea:focus{
    background: rgba(255,255,255,0.18);
    transform:scale(1.02);

    box-shadow:0 0 15px rgba(255,255,255,0.15);
}

/* Textarea */

textarea{
    min-height:120px;
    resize:none;
}

/* Date Input */

input[type="date"]{
    color:#fff;
}

/* Button */

button{
    width:100%;
    padding:15px;

    border:none;
    border-radius:14px;

    background: linear-gradient(135deg,#3b82f6,#2563eb);
    color:white;

    font-size:17px;
    font-weight:bold;

    cursor:pointer;
    transition:0.3s;
}

/* Hover */

button:hover{
    transform:translateY(-3px);

    box-shadow:0 10px 25px rgba(59,130,246,0.4);
}

/* Responsive */

@media(max-width:600px){

    form{
        padding:25px;
    }

    form h2{
        font-size:26px;
    }
}

</style>

</head>

<body>

<form action="/first-project/item/items.jsp">

    <h2>Document Form</h2>

    <div class="input-box">
        <label>ID</label>
        <input type="number" name="id" placeholder="Enter ID" required>
    </div>

    <div class="input-box">
        <label>Description</label>
        <textarea name="description" placeholder="Enter description" required></textarea>
    </div>

    <div class="input-box">
        <label>Issue Date</label>
        <input type="date" name="issueDate" required>
    </div>

    <div class="input-box">
        <label>Expiry Date</label>
        <input type="date" name="expiryDate" required>
    </div>

    <button type="submit">Save Document</button>

</form>

</body>
</html>