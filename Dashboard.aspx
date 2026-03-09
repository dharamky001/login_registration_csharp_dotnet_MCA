<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="myreg.Dashboard" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>User Dashboard</title>

    <style>
        body {
            margin: 0;
            min-height: 100vh;
            font-family: 'Segoe UI', Tahoma, sans-serif;
            background: linear-gradient(135deg, #eef2f7, #d9e4f5);
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .dashboard-card {
            width: 520px;
            background: #ffffff;
            padding: 30px 35px;
            border-radius: 16px;
            box-shadow: 0 18px 40px rgba(0,0,0,0.18);
        }

        .dashboard-card h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #2c3e50;
            font-weight: 600;
        }

        .profile-row {
            display: flex;
            justify-content: space-between;
            padding: 10px 0;
            border-bottom: 1px solid #eee;
            font-size: 14px;
        }

        .profile-row span:first-child {
            color: #666;
            font-weight: 500;
        }

        .profile-row span:last-child {
            color: #333;
            font-weight: 600;
        }

        .profile-row input,
        .profile-row select {
            width: 65%;
            padding: 8px 10px;
            border-radius: 8px;
            border: 1px solid #dcdcdc;
            background: #f9f9f9;
            outline: none;
        }

        .profile-row input:focus,
        .profile-row select:focus {
            border-color: #007bff;
            background: #ffffff;
        }

        .button-row {
            display: flex;
            justify-content: space-between;
            margin-top: 25px;
        }

        .btn {
            padding: 11px 22px;
            border-radius: 25px;
            border: none;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.3s;
        }

        .btn-edit {
            background: linear-gradient(135deg, #007bff, #0056b3);
            color: white;
        }

        .btn-edit:hover {
            background: linear-gradient(135deg, #0056b3, #003f88);
        }

        .btn-save {
            background: linear-gradient(135deg, #28a745, #1e7e34);
            color: white;
        }

        .btn-save:hover {
            background: linear-gradient(135deg, #1e7e34, #155d27);
        }

        .btn-logout {
            background: linear-gradient(135deg, #dc3545, #b02a37);
            color: white;
        }

        .btn-logout:hover {
            background: linear-gradient(135deg, #b02a37, #7a1d25);
        }

        .msg {
            text-align: center;
            margin-top: 15px;
            font-size: 14px;
            color: green;
        }
    </style>
</head>

<body>
<form id="form1" runat="server">

<div class="dashboard-card">
    <h2>User Dashboard</h2>

    <div class="profile-row">
        <span>Full Name</span>
        <span>
            <asp:Label ID="lblName" runat="server" />
            <asp:TextBox ID="txtName" runat="server" Visible="false" />
        </span>
    </div>

    <div class="profile-row">
        <span>Gender</span>
        <span>
            <asp:Label ID="lblGender" runat="server" />
            <asp:DropDownList ID="ddlGender" runat="server" Visible="false">
                <asp:ListItem>Male</asp:ListItem>
                <asp:ListItem>Female</asp:ListItem>
                <asp:ListItem>Others</asp:ListItem>
            </asp:DropDownList>
        </span>
    </div>

    <div class="profile-row">
        <span>Phone</span>
        <span>
            <asp:Label ID="lblPhone" runat="server" />
            <asp:TextBox ID="txtPhone" runat="server" Visible="false" />
        </span>
    </div>

    <div class="profile-row">
        <span>Email</span>
        <span>
            <asp:Label ID="lblEmail" runat="server" />
            <asp:TextBox ID="txtEmail" runat="server" Visible="false" />
        </span>
    </div>

    <div class="profile-row">
        <span>Username</span>
        <span>
            <asp:Label ID="lblUsername" runat="server" />
        </span>
    </div>

    <div class="button-row">
        <asp:Button ID="btnEdit" runat="server"
            Text="Edit Profile"
            CssClass="btn btn-edit"
            OnClick="btnEdit_Click" />

        <asp:Button ID="btnSave" runat="server"
            Text="Save"
            Visible="false"
            CssClass="btn btn-save"
            OnClick="btnSave_Click" />

        <asp:Button ID="btnLogout" runat="server"
            Text="Logout"
            CssClass="btn btn-logout"
            OnClick="btnLogout_Click" />
    </div>

    <asp:Label ID="lblMsg" runat="server" CssClass="msg" />

</div>

</form>
</body>
</html>