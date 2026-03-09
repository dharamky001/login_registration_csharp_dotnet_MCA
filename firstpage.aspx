<%@ Page Language="C#" AutoEventWireup="true" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>by Dharam</title>

    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;700&display=swap" rel="stylesheet" />

    <style>
        :root {
            --bg-dark: #09021a;
            --text-white: #ffffff;
            --accent-purple: #4a148c;
        }

        body, html {
            margin: 0;
            padding: 0;
            height: 100%;
            font-family: 'Inter', sans-serif;
            background-color: var(--bg-dark);
            color: var(--text-white);
            overflow: hidden;
        }

        .blob-container {
            position: absolute;
            top: 0;
            right: 0;
            width: 60%;
            height: 100%;
            z-index: 1;
            background: radial-gradient(circle at 70% 50%, #200a4d 0%, transparent 70%);
        }

        nav {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 40px 80px;
            position: relative;
            z-index: 10;
        }

        .logo {
            font-weight: 700;
            font-size: 1.5rem;
        }

        .nav-links a {
            color: var(--text-white);
            text-decoration: none;
            margin-left: 30px;
            opacity: 0.8;
        }

        .nav-links a:hover {
            opacity: 1;
        }

        main {
            padding: 100px 80px;
            position: relative;
            z-index: 10;
            max-width: 600px;
        }

        h1 {
            font-size: 4rem;
            line-height: 1.1;
        }

        .footer-ui {
            position: absolute;
            bottom: 40px;
            left: 80px;
            right: 80px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            z-index: 10;
        }

        .social-icons span {
            border: 1px solid rgba(255,255,255,0.3);
            padding: 8px;
            border-radius: 50%;
            cursor: pointer;
        }

        .search-btn {
            border: 1px solid white;
            padding: 10px 40px;
            border-radius: 25px;
            background: transparent;
            color: white;
            cursor: pointer;
        }

        .abstract-shape {
            position: absolute;
            top: 20%;
            right: 10%;
            width: 400px;
            height: 400px;
            background: linear-gradient(135deg, #1a0b3a 0%, #3e1b8a 100%);
            border-radius: 30% 70% 70% 30% / 30% 30% 70% 70%;
            box-shadow: inset -20px -20px 50px rgba(0,0,0,0.5);
            z-index: 2;
        }
    </style>
</head>

<body>
<form id="form1" runat="server">

    <div class="blob-container">
        <div class="abstract-shape"></div>
    </div>

    <nav>
        <div class="logo"></div>
        <div class="nav-links">
           <a href="WebForm1.aspx">Registration</a>
            <a href="Login.aspx">Login</a>
            <a href="abouts.aspx">About</a>
            
        </div>
    </nav>

    <main>
        <h1>Student Registration Portal</h1>
    </main>

    <div class="footer-ui">
        <div></div>

        <div class="social-icons">
            <a href="mailto:yourgmail@gmail.com" title="Contact by Gmail" style="text-decoration:none;">
    <span>✉</span>
</a>

        </div>

        <asp:Button 
    ID="btnSearch" 
    runat="server" 
    Text="Search" 
    CssClass="search-btn"
    PostBackUrl="~/Search.aspx" />

    </div>

</form>
</body>
</html>
