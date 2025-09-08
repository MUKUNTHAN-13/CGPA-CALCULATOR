<%@ Page Language="C#" AutoEventWireup="true" CodeFile="withgpa.aspx.cs" Inherits="withgpa" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" 
    "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Calculate CGPA</title>
    <style>
        body {
            font-family: 'Times New Roman', Times, serif;
            background-color: #f9f9f9;
            margin: 0;
            padding: 0;
        }

        .container {
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            min-height: 90vh;
        }

        h1 {
            font-size: 32px;
            color: black;
            margin-bottom: 20px;
        }

        .form-box {
            background: white;
            font-size: 25px;
            font-weight: bold;
            padding: 30px 40px;
            border: 2px solid black;
            border-radius: 10px;
            box-shadow: 0px 4px 12px rgba(0, 0, 0, 0.15);
            text-align: center;
            width: 320px;
        }

        label {
            font-weight: bold;
            color: black;
            display: block;
            margin-bottom: 10px;
        }

        input[type="text"], .aspNetDisabled {
            width: 100%;
            height: 35px;
            margin-bottom: 15px;
            padding: 5px;
            border: 2px solid black;
            border-radius: 5px;
            font-size: 16px;
        }

        .btn-calc {
            background-color: black;
            color: white;
            border: 2px solid black;
            padding: 10px 20px;
            border-radius: 5px;
            font-weight: bold;
            transition: all 0.3s ease;
            cursor: pointer;
            margin-top: 10px;
        }

        .btn-calc:hover {
            background-color: white;
            color: black;
        }

        .result {
            margin-top: 15px;
            font-size: 18px;
            font-weight: bold;
            color: red;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h1>CGPA CALCULATOR</h1>
            <div class="form-box">
                <asp:Label ID="lblInfo" runat="server" Text="Enter 6 Semester GPAs"></asp:Label>
                <br />
                <br />
                <asp:TextBox ID="txtG1" runat="server"></asp:TextBox>
                <asp:TextBox ID="txtG2" runat="server"></asp:TextBox>
                <asp:TextBox ID="txtG3" runat="server"></asp:TextBox>
                <asp:TextBox ID="txtG4" runat="server"></asp:TextBox>
                <asp:TextBox ID="txtG5" runat="server"></asp:TextBox>
                <asp:TextBox ID="txtG6" runat="server"></asp:TextBox>

                <asp:Button ID="btnCalc" runat="server" Text="Calculate CGPA" CssClass="btn-calc" OnClick="btnCalc_Click" />
                <br />
                <br />
                <asp:Label ID="lblResult" runat="server" CssClass="result"></asp:Label>
            </div>
        </div>
    </form>
</body>
</html>
