<%@ Page Language="C#" AutoEventWireup="true" CodeFile="choice.aspx.cs" Inherits="choice" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Choose Calculation Mode</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #f9f9f9, #e6e6e6);
            margin: 0;
            padding: 0;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }
        .card {
            background: #ffffff;
            padding: 40px 30px;
            border-radius: 15px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
            text-align: center;
            width: 350px;
        }
        h1 {
            margin-bottom: 20px;
            font-size: 24px;
            color: #333;
        }
        .btn {
            display: block;
            width: 100%;
            margin: 10px 0;
            padding: 14px 0;
            background: #333;
            color: #fff;
            font-size: 16px;
            font-weight: bold;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: background 0.3s ease;
        }
        .btn:hover {
            background: #555;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="card">
            <h1>Choose Calculation Mode</h1>
            <asp:Button ID="Button1" runat="server" CssClass="btn" 
                Text="Calculate with GPA" OnClick="withgpa_btn" />
            <asp:Button ID="Button2" runat="server" CssClass="btn" 
                Text="Calculate without GPA" OnClick="withoutgpa_btn" />
        </div>
    </form>
</body>
</html>
