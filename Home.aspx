<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Home.aspx.cs"
    Inherits="myreq.Home" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Home</title>

    <style>
        body {
            font-family: Arial;
            background: #f4f6f8;
        }
        .card {
            width: 400px;
            margin: 100px auto;
            background: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 0 12px #ccc;
            text-align: center;
        }
        .btn {
            width: 100%;
            padding: 12px;
            margin: 10px 0;
            font-size: 16px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }
        .login { background: #28a745; color: white; }
        .register { background: #007bff; color: white; }
        .search { background: #6c757d; color: white; }
    </style>
</head>

<body>
<form id="form1" runat="server">

<div class="card">
    <h2>Welcome</h2>
    <p>Select an option</p>

    <asp:Button ID="btnLogin" runat="server"
        Text="Login"
        CssClass="btn login"
        OnClick="btnLogin_Click" />

    <asp:Button ID="btnRegister" runat="server"
        Text="Registration"
        CssClass="btn register"
        OnClick="btnRegister_Click" />

    <asp:Button ID="btnSearch" runat="server"
        Text="Search"
        CssClass="btn search"
        OnClick="btnSearch_Click" />
</div>

</form>
</body>
</html>
