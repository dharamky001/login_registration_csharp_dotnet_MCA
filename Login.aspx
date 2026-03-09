<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Login.aspx.cs"
    Inherits="myreq.Login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>User Login</title>

    <style>
        body {
            margin: 0;
            padding: 0;
            min-height: 100vh;
            font-family: 'Segoe UI', Tahoma, sans-serif;
            background: linear-gradient(135deg, #e8f5e9, #c8e6c9);
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .login-card {
            width: 380px;
            background: #ffffff;
            padding: 40px 35px;
            border-radius: 16px;
            box-shadow: 0 18px 40px rgba(0,0,0,0.18);
        }

        .login-card h2 {
            text-align: center;
            margin-bottom: 30px;
            color: #2c3e50;
            font-weight: 600;
        }

        .field-label {
            font-size: 14px;
            color: #555;
            margin-top: 14px;
            display: block;
        }

        .login-card input {
            width: 100%;
            padding: 12px 14px;
            margin-top: 6px;
            border-radius: 8px;
            border: 1px solid #d0d0d0;
            background: #f7f7f7;
            outline: none;
            font-size: 14px;
            transition: 0.3s;
        }

        .login-card input:focus {
            border-color: #28a745;
            background: #fff;
            box-shadow: 0 0 0 2px rgba(40,167,69,0.15);
        }

       .btn-login {
    width: 100%;
    padding: 12px;
    margin-top: 25px;

    background: linear-gradient(135deg, #28a745, #1e7e34) !important;
    color: #ffffff !important;

    border: none;
    border-radius: 25px;

    font-weight: 600;
    font-size: 15px;
    cursor: pointer;

    appearance: none;
    -webkit-appearance: none;
    -moz-appearance: none;

    outline: none;
    box-shadow: none;

    transition: all 0.3s ease;
}



       .btn-login:hover {
    background: linear-gradient(135deg, #007bff, #0056b3);
    transform: translateY(-1px);
    box-shadow: 0 6px 16px rgba(0,0,0,0.25);
}


        .error {
            color: #e74c3c;
            font-size: 12px;
            margin-top: 4px;
            display: block;
        }

        .msg {
            text-align: center;
            margin-top: 18px;
            font-size: 14px;
            color: #555;
        }

        .footer-text {
            margin-top: 25px;
            text-align: center;
            font-size: 13px;
            color: #777;
           
        }

     .footer-text a {
    color: #28a745;
    text-decoration: none;
    font-weight: 600;
}

       .footer-text a:hover {
    color: #1e7e34;
    text-decoration: underline;
    background-color:aqua;
}
    </style>
</head>

<body>
<form id="form1" runat="server">

    <div class="login-card">
        <h2>User Login</h2>

        <span class="field-label">Username or Email</span>
        <asp:TextBox ID="txtUser" runat="server" />
        <asp:RequiredFieldValidator 
            runat="server"
            ControlToValidate="txtUser"
            ErrorMessage="Username or Email is required"
            CssClass="error" />

        <span class="field-label">Password</span>
        <asp:TextBox ID="txtPass" runat="server" TextMode="Password" />
        <asp:RequiredFieldValidator 
            runat="server"
            ControlToValidate="txtPass"
            ErrorMessage="Password is required"
            CssClass="error" />

        <asp:Button 
            ID="btnLogin"
            runat="server"
            Text="Login"
            CssClass="btn-login"
            OnClick="btnLogin_Click" />

        <asp:Label ID="lblMsg" runat="server" CssClass="msg" />

        <div class="footer-text">
            Don’t have an account?
            <a href="WebForm1.aspx">Register</a>
        </div>
    </div>

</form>
</body>
</html>
