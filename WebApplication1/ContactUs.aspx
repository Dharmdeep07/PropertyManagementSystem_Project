<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ContactUs.aspx.cs" Inherits="WebApplication1.ContactUs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
    <title>Contact Us - Property Management</title>

<style>
    body {
        margin:0;
        font-family:Segoe UI;
        background: linear-gradient(120deg,#1f4037,#99f2c8);
    }

    .card {
        width:450px;
        margin:70px auto;
        padding:35px;
        background:white;
        border-radius:15px;
        box-shadow:0 15px 35px rgba(0,0,0,0.2);
        animation: fadeSlide 0.8s ease-in-out;
    }

    @keyframes fadeSlide {
        from {opacity:0; transform:translateY(40px);}
        to {opacity:1; transform:translateY(0);}
    }

    h2 {
        text-align:center;
        margin-bottom:20px;
        color:#1f4037;
    }

    .form-control {
        width:100%;
        padding:10px;
        margin-top:10px;
        border-radius:8px;
        border:1px solid #ccc;
    }

    .btnSubmit {
        width:100%;
        padding:12px;
        margin-top:15px;
        border:none;
        border-radius:8px;
        background:#1f4037;
        color:white;
        cursor:pointer;
        transition:0.3s;
    }

    .btnSubmit:hover {
        background:#14532d;
        transform:scale(1.05);
    }

    .success {
        text-align:center;
        margin-top:15px;
        color:green;
        font-weight:bold;
    }
</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="card">
    <h2>Share Your Experience</h2>

    <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Full Name" Required="true" />
    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Email" Required="true" />
    <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="Phone" />
    <asp:TextBox ID="txtSubject" runat="server" CssClass="form-control" placeholder="Subject" />

    <asp:DropDownList ID="ddlRating" runat="server" CssClass="form-control">
        <asp:ListItem Text="Select Rating" Value="" />
        <asp:ListItem Text="1 - Poor" Value="1" />
        <asp:ListItem Text="2 - Fair" Value="2" />
        <asp:ListItem Text="3 - Good" Value="3" />
        <asp:ListItem Text="4 - Very Good" Value="4" />
        <asp:ListItem Text="5 - Excellent" Value="5" />
    </asp:DropDownList>

    <asp:TextBox ID="txtMessage" runat="server"
        CssClass="form-control"
        TextMode="MultiLine"
        Rows="4"
        placeholder="Write your feedback..." />

    <asp:Button ID="btnSubmit" runat="server"
        Text="Submit Feedback"
        CssClass="btnSubmit"
        OnClick="btnSubmit_Click" />

    <asp:Label ID="lblMsg" runat="server" CssClass="success" />
</div>
</asp:Content>
