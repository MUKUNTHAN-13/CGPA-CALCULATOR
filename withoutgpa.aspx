<%@ Page Language="C#" AutoEventWireup="true" CodeFile="withoutgpa.aspx.cs" Inherits="withoutgpa" %>
<!DOCTYPE html>
<html>
<head id="Head1" runat="server">
    <title>GPA Calculator (Without GPA)</title>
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
            padding: 30px 40px;
            border: 2px solid black;
            border-radius: 10px;
            box-shadow: 0px 4px 12px rgba(0, 0, 0, 0.15);
            width: 400px;
            text-align: center;
        }

        label {
            font-weight: bold;
            color: black;
        }

        select, input[type="text"] {
            padding: 6px;
            font-size: 16px;
            border: 2px solid black;
            border-radius: 5px;
        }

        .row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 10px;
            gap: 5px;
        }

        .subject-label {
            width: 80px;
            text-align: left;
        }

        .credit-box {
            width: 70px;
        }

        .grade-box {
            width: 90px;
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
            color: Red;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h1>GPA CALCULATOR</h1>
            <div class="form-box">
                <asp:Label ID="lblSelect" runat="server" Text="Select Number of Subjects:"></asp:Label>
                <asp:DropDownList ID="ddlSubjects" runat="server" AutoPostBack="true"
                    OnSelectedIndexChanged="ddlSubjects_SelectedIndexChanged">
                    <asp:ListItem Text="Select" Value="0" />
                    <asp:ListItem Text="1" Value="1" />
                    <asp:ListItem Text="2" Value="2" />
                    <asp:ListItem Text="3" Value="3" />
                    <asp:ListItem Text="4" Value="4" />
                    <asp:ListItem Text="5" Value="5" />
                    <asp:ListItem Text="6" Value="6" />
                    <asp:ListItem Text="7" Value="7" />
                    <asp:ListItem Text="8" Value="8" />
                </asp:DropDownList>

                <br /><br />
                <asp:PlaceHolder ID="phMarks" runat="server"></asp:PlaceHolder>

                <asp:Button ID="btnCalculate" runat="server" Text="Calculate GPA" CssClass="btn-calc" OnClick="btnCalculate_Click" />
                <br />
                <br />
                <asp:Label ID="lblResult" runat="server" CssClass="result"></asp:Label>
            </div>
        </div>
    </form>
</body>
</html>
