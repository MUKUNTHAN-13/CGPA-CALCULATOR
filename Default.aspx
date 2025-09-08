<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    CodeFile="Default.aspx.cs" Inherits="_Default" %>

<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
    <style type=text/css>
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
            min-height: 80vh;
        }

        h1 {
            color: black;
            margin-bottom: 30px;
            font-weight: bold;
            font-size: 40px;
        }

        .form-box {
            background: white;
            padding: 30px 40px;
            border: 2px solid black;
            border-radius: 10px;
            box-shadow: 0px 4px 12px rgba(0, 0, 0, 0.15);
            width: 300px;
            text-align: center;
        }

        label {
            font-weight: bold;
            color: black;
            margin-top: 10px;
            display: block;
            text-align: left;
        }

        input[type="text"], select, .aspNetDisabled {
            width: 100%;
            height: 35px;
            margin: 5px 0 15px 0;
            border: 2px solid black;
            border-radius: 5px;
            padding: 5px;
        }

        .btn-next {
            background-color: black;
            color: white;
            border: 2px solid black;
            padding: 8px 16px;
            border-radius: 5px;
            font-weight: bold;
            transition: all 0.3s ease;
            cursor: pointer;
        }

        .btn-next:hover {
            background-color: white;
            color: black;
        }

        .message {
            margin-top: 15px;
            color: black;
            font-style: italic;
        }
    </style>
</asp:Content>

<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent">
    <div class="container">
        <h1>CGPA CALCULATOR</h1>
        <div class="form-box">
            <asp:Label ID="Label1" runat="server" Text="Name"></asp:Label>
            <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>

            <asp:Label ID="Label2" runat="server" Text="Stream"></asp:Label>
            <asp:DropDownList ID="DropDownList1" runat="server">
                <asp:ListItem Text="--Select Stream--" Value=""></asp:ListItem>
                <asp:ListItem Text="B.Sc" Value="sci"></asp:ListItem>
                <asp:ListItem Text="BA" Value="lan"></asp:ListItem>
                <asp:ListItem Text="B.Com" Value="com"></asp:ListItem>
            </asp:DropDownList>

            <asp:Label ID="Label3" runat="server" Text="Department"></asp:Label>
            <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>

            <asp:Button ID="Button1" runat="server" Text="Next" CssClass="btn-next" OnClick="Insert" />
            <asp:Label ID="lblMessage" runat="server" CssClass="message" Text=""></asp:Label>
        </div>
    </div>
</asp:Content>
