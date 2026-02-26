<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="dashboard.aspx.cs" Inherits="WebApplication1.admin.dashboard" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
    <link href="admin.css" rel="stylesheet" />
    <style type="text/css">
        .admin-table {}
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="admin-container">
        <div class="admin-stats">
    <div class="stat-card">
        <h3>Total Users</h3>
        <p><asp:Literal ID="litTotalUsers" runat="server">0</asp:Literal></p>
    </div>

    <div class="stat-card sellers">
        <h3>Total Sellers</h3>
        <p><asp:Literal ID="litTotalSellers" runat="server">0</asp:Literal></p>
    </div>

    <div class="stat-card listings">
        <h3>Total Listings</h3>
        <p><asp:Literal ID="litTotalProperties" runat="server">0</asp:Literal></p>
    </div>
</div>

        <div class="section-header">
            <h2 style="font-size: 2rem;">User <span style="color: #2563eb;">Management</span></h2>
            <p style="margin-bottom: 25px;">Administrative control center for platform participants.</p>
        </div>

        <div class="table-wrapper">
            <asp:GridView ID="gvUsers" runat="server" AutoGenerateColumns="False" 
                DataKeyNames="Id" OnRowDeleting="gvUsers_RowDeleting" 
                OnRowEditing="gvUsers_RowEditing" 
                CssClass="admin-table" GridLines="None" Width="763px">
                <Columns>
                    <asp:BoundField DataField="Id" HeaderText="ID" ItemStyle-Font-Bold="true" />
                    <asp:BoundField DataField="username" HeaderText="Username" />
                    <asp:BoundField DataField="email" HeaderText="Email Address" />
                    <asp:TemplateField HeaderText="User Role">
                        <ItemTemplate>
                            <span class='<%# "role-badge " + Eval("role").ToString().ToLower() %>'>
                                <%# Eval("role") %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Dashboard Actions">
                        <ItemTemplate>
                            <div class="action-cell">
                                <asp:HyperLink ID="lnkViewProps" runat="server" Text="🔍 Properties" 
                                    Visible='<%# Eval("role").ToString().ToLower() == "seller" %>'
                                    NavigateUrl='<%# "manageProperties.aspx?sid=" + Eval("Id") %>' 
                                    CssClass="btn-view" />
                                
                                <asp:LinkButton ID="btnDelete" runat="server" CommandName="Delete" 
                                    Text="🗑️ Delete" OnClientClick="return confirm('Are you sure?');" 
                                    CssClass="btn-delete-small" />
                            </div>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>
</asp:Content>
