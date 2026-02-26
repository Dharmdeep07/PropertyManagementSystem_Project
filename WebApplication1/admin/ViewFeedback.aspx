<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ViewFeedback.aspx.cs" Inherits="WebApplication1.admin.ViewFeedback" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
    <title>Admin - Customer Feedback</title>

<style>
    body { font-family:Segoe UI; background:#f4f6f9; }
    h2 { text-align:center; margin-top:20px; }

    .grid {
        width:90%;
        margin:30px auto;
        box-shadow:0 10px 25px rgba(0,0,0,0.1);
        margin-bottom: 215px;
    }

    .grid th {
        background:#1f4037;
        color:white;
        padding:10px;
    }

    .grid td {
        padding:8px;
        background:white;
    }
</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Customer Feedback Management</h2>

<asp:GridView ID="GridView1" runat="server"
    AutoGenerateColumns="False"
    CssClass="grid"
    DataKeyNames="ContactID"
    OnRowDeleting="GridView1_RowDeleting">

    <Columns>
        <asp:BoundField DataField="ContactID" HeaderText="ID" />
        <asp:BoundField DataField="FullName" HeaderText="Name" />
        <asp:BoundField DataField="Email" HeaderText="Email" />
        <asp:BoundField DataField="Subject" HeaderText="Subject" />
        <asp:BoundField DataField="Message" HeaderText="Message" />
        <asp:BoundField DataField="Rating" HeaderText="Rating" />
        <asp:BoundField DataField="SubmittedDate" HeaderText="Date" />
        <asp:CommandField ShowDeleteButton="True" />
    </Columns>

</asp:GridView>
</asp:Content>
