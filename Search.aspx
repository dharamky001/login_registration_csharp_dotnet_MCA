<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Search.aspx.cs"
    Inherits="myreq.Search" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Search User</title>

    <style>
        body {
            font-family: 'Segoe UI', Tahoma, sans-serif;
            background: #f4f6f8;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        .card {
            width: 650px;
            background: #ffffff;
            padding: 30px 35px;
            border-radius: 14px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.15);
        }

        h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #2c3e50;
            font-weight: 600;
        }

        .search-row {
            display: flex;
            gap: 10px;
            margin-bottom: 20px;
        }

        input[type="text"] {
            flex: 1;
            padding: 11px 12px;
            border-radius: 8px;
            border: 1px solid #dcdcdc;
            background: #f9f9f9;
            outline: none;
        }

        input[type="text"]:focus {
            border-color: #007bff;
            background: #eee;
            box-shadow: 0 0 0 2px rgba(0,123,255,0.1);
        }

        .btn {
            padding: 11px 18px;
            background: linear-gradient(135deg, #007bff, #0056b3);
            color: white;
            border: none;
            border-radius: 8px;
            font-weight: 600;
            cursor: pointer;
        }

        .btn:hover {
            box-shadow: 0 6px 15px rgba(0,0,0,0.2);
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }

        th, td {
            padding: 10px;
            border: 1px solid #e0e0e0;
            text-align: left;
        }

        th {
            background: #f1f1f1;
        }

        .footer-btn {
            margin-top: 20px;
            text-align: center;
        }
    </style>
</head>

<body>
<form id="form1" runat="server">

<div class="card">
    <h2>Search User</h2>

    <div class="search-row">
        <asp:TextBox ID="txtSearch" runat="server"
            placeholder="Enter username , phone number ,fullname " />

        <asp:Button ID="btnSearch" runat="server"
            Text="Search"
            CssClass="btn"
            OnClick="btnSearch_Click" />
    </div>

    <asp:GridView ID="gvUsers" runat="server"
        AutoGenerateColumns="False"
        EmptyDataText="No record found">
        <Columns>
            <asp:BoundField DataField="FullName" HeaderText="Full Name" />
            <asp:BoundField DataField="Gender" HeaderText="Gender" />
            <asp:BoundField DataField="Phone" HeaderText="Phone" />
            <asp:BoundField DataField="Email" HeaderText="Email" />
            <asp:BoundField DataField="Username" HeaderText="Username" />
        </Columns>
    </asp:GridView>

    <div class="footer-btn">
        <asp:Button ID="btnHome" runat="server"
            Text="Back to Home"
            CssClass="btn"
            OnClick="btnHome_Click" />
    </div>
</div>

</form>
</body>
</html>
