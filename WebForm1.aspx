<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="WebForm1.aspx.cs"
    Inherits="myreq.WebForm1" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>User Registration</title>

    <style>
        body {
            font-family: 'Segoe UI', Tahoma, sans-serif;
            background: linear-gradient(135deg, #e3f2fd, #bbdefb);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        .card {
            width: 420px;
            background: #ffffff;
            padding: 30px 35px;
            border-radius: 12px;
            box-shadow: 0 12px 30px rgba(0,0,0,0.12);
        }

        h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #2c3e50;
            font-weight: 600;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        td {
            padding: 8px 0;
            border: none;
            color: #333;
            font-size: 14px;
        }

        input[type="text"],
        input[type="password"] {
            width: 100%;
            padding: 11px 12px;
            border-radius: 8px;
            border: 1px solid #dcdcdc;
            background: #f9f9f9;
            outline: none;
            transition: 0.3s;
        }

        input[type="text"]:focus,
        input[type="password"]:focus {
            border-color: #007bff;
            background: #ffffff;
            box-shadow: 0 0 0 2px rgba(0,123,255,0.1);
        }

        .card input[type="radio"] {
            margin-right: 4px;
        }

        /* REGISTER BUTTON */
        .btn {
            background: linear-gradient(135deg, #007bff, #0056b3);
            color: white;
            padding: 11px 20px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 600;
            font-size: 14px;
            transition: 0.3s;
        }

        .btn:hover {
            background: linear-gradient(135deg, #0056b3, #003f88);
            transform: translateY(-1px);
            box-shadow: 0 6px 16px rgba(0,0,0,0.25);
        }

        /* BACK BUTTON */
        .btn-back {
            background: linear-gradient(135deg, #6c757d, #495057);
            color: white;
            padding: 10px 18px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 600;
            font-size: 14px;
            transition: 0.3s;
        }

        .btn-back:hover {
            background: linear-gradient(135deg, #495057, #343a40);
            transform: translateY(-1px);
            box-shadow: 0 6px 16px rgba(0,0,0,0.25);
        }

        .button-row {
            display: flex;
            justify-content: space-between;
            margin-top: 15px;
        }

        .error {
            color: #e74c3c;
            font-size: 12px;
            display: block;
            margin-top: 2px;
        }

        #lblMsg {
            display: block;
            margin-top: 15px;
            text-align: center;
            font-size: 14px;
        }
    </style>
</head>

<body>
<form id="form1" runat="server">

    <div class="card">
        <h2>Registration Form</h2>

        <table>
            <tr>
                <td>Full Name</td>
                <td>
                    <asp:TextBox ID="txtName" runat="server" />
                    <asp:RequiredFieldValidator runat="server"
                        ControlToValidate="txtName"
                        ErrorMessage="Full Name is required"
                        CssClass="error" />
                </td>
            </tr>

            <tr>
                <td>Gender</td>
                <td>
                    <asp:RadioButtonList ID="rblGender" runat="server" RepeatDirection="Horizontal">
                        <asp:ListItem>Male</asp:ListItem>
                        <asp:ListItem>Female</asp:ListItem>
                        <asp:ListItem>Others</asp:ListItem>
                    </asp:RadioButtonList>
                    <asp:RequiredFieldValidator runat="server"
                        ControlToValidate="rblGender"
                        InitialValue=""
                        ErrorMessage="Please select Gender"
                        CssClass="error" />
                </td>
            </tr>

            <tr>
                <td>Phone</td>
                <td>
                    <asp:TextBox ID="txtPhone" runat="server" />
                    <asp:RequiredFieldValidator runat="server"
                        ControlToValidate="txtPhone"
                        ErrorMessage="Phone is required"
                        CssClass="error" />
                </td>
            </tr>

            <tr>
                <td>Email</td>
                <td>
                    <asp:TextBox ID="txtEmail" runat="server" />
                    <asp:RequiredFieldValidator runat="server"
                        ControlToValidate="txtEmail"
                        ErrorMessage="Email is required"
                        CssClass="error" />
                </td>
            </tr>

            <tr>
                <td>Username</td>
                <td>
                    <asp:TextBox ID="txtUsername" runat="server" />
                    <asp:RequiredFieldValidator runat="server"
                        ControlToValidate="txtUsername"
                        ErrorMessage="Username is required"
                        CssClass="error" />
                </td>
            </tr>

            <tr>
                <td>Password</td>
                <td>
                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" />
                    <asp:RequiredFieldValidator runat="server"
                        ControlToValidate="txtPassword"
                        ErrorMessage="Password is required"
                        CssClass="error" />
                </td>
            </tr>
        </table>

        <!-- BUTTON ROW -->
        <div class="button-row">
            <asp:Button 
                ID="btnBackHome"
                runat="server"
                Text="Back to Home"
                CssClass="btn-back"
                CausesValidation="false"
                OnClick="btnBackHome_Click" />

            <asp:Button 
                ID="btnRegister" 
                runat="server"
                Text="Register"
                CssClass="btn"
                OnClick="btnRegister_Click" />
        </div>

        <asp:Label ID="lblMsg" runat="server" />
    </div>

</form>
</body>
</html>
