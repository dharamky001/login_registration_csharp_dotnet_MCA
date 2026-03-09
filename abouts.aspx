<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="abouts.aspx.cs"
    Inherits="myreg.abouts" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>About Project</title>

    <style>
        body {
            margin: 0;
            padding: 0;
            min-height: 100vh;
            font-family: 'Segoe UI', Tahoma, sans-serif;
            background: linear-gradient(135deg, #e3f2fd, #bbdefb);
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .about-card {
            width: 720px;
            background: #ffffff;
            padding: 40px 45px;
            border-radius: 16px;
            box-shadow: 0 18px 40px rgba(0,0,0,0.15);
        }

        .about-card h2 {
            text-align: center;
            color: #2c3e50;
            margin-bottom: 25px;
            font-weight: 600;
        }

        .about-card p {
            font-size: 15px;
            line-height: 1.8;
            color: #444;
            text-align: justify;
        }

        .highlight {
            color: #007bff;
            font-weight: 600;
        }

        .footer {
            margin-top: 30px;
            text-align: center;
            font-size: 14px;
            color: #666;
        }

        .footer span {
            font-weight: 600;
            color: #2c3e50;
        }

        .btn-home {
            display: inline-block;
            margin-top: 25px;
            padding: 10px 28px;
            background: linear-gradient(135deg, #007bff, #0056b3);
            color: #fff;
            text-decoration: none;
            border-radius: 25px;
            font-weight: 600;
            transition: 0.3s;
        }

        .btn-home:hover {
            box-shadow: 0 8px 18px rgba(0,0,0,0.2);
            transform: translateY(-1px);
        }
    </style>
</head>

<body>
<form id="form1" runat="server">

    <div class="about-card">
        <h2>About This Project</h2>

        <p>
            I would like to express my sincere gratitude to 
            <span class="highlight">Biru Rajak</span> for providing me with the opportunity to work on the 
            <span class="highlight">Student Registration Form</span> project.
            This project has significantly enhanced my understanding of 
            <span class="highlight">C# programming</span> and the 
            <span class="highlight">.NET framework</span>.
        </p>

        <p>
            I also extend my appreciation to my classmates for their collaborative spirit and to the laboratory staff at 
            <span class="highlight">Kazi Nazrul University</span> for their technical assistance and support during the development phase.
        </p>

        <div class="footer">
            Developed by <span>Dharam Kumar</span>
        </div>

        <div style="text-align:center;">
            <a href="FirstPage.aspx" class="btn-home">Back to Home</a>
        </div>
    </div>

</form>
</body>
</html>
