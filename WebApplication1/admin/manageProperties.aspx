<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="manageProperties.aspx.cs" Inherits="WebApplication1.admin.manageProperties" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="admin-container" style="padding: 40px 5%;">
        <div class="section-header">
            <h2>Seller <span>Properties</span></h2>
            <p>Moderating listings for Seller ID: <asp:Label ID="lblSellerId" runat="server" Font-Bold="true"></asp:Label></p>
        </div>

        <div class="property-grid">
            <asp:Repeater ID="rptProperties" runat="server">
                <ItemTemplate>
                    <div class="property-card">
                        <div class="card-image">
                            <img src='<%# ResolveUrl("~/" + Eval("image").ToString().Split('|')[0]) %>' alt="Property" />
                            <span class="property-tag"><%# Eval("property_type") %></span>
                        </div>
                        <div class="card-content">
                            <h3><%# Eval("title") %></h3>
                            <p class="location">📍 <%# Eval("location") %></p>
                            <div class="card-footer-price">
                                <span class="price">₹ <%# string.Format("{0:N0}", Eval("price")) %></span>
                            </div>
                            
                            <div class="seller-actions" style="display: grid; grid-template-columns: 1fr 1fr; gap: 10px; margin-top: 15px;">
                                <asp:HyperLink ID="lnkEdit" runat="server" 
                                    NavigateUrl='<%# "../seller/updateProperty.aspx?id=" + Eval("Id") %>' 
                                    CssClass="btn-view" style="text-align:center;">Edit Listing</asp:HyperLink>
                                
                                <asp:LinkButton ID="btnDelete" runat="server" 
                                    OnClientClick="return confirm('Admin: Are you sure you want to delete this property?');"
                                    CommandArgument='<%# Eval("Id") %>' 
                                    OnCommand="btnDelete_Command" 
                                    CssClass="btn-delete-small" style="text-align:center;">Delete</asp:LinkButton>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
        
        <div style="margin-top: 30px;">
            <a href="dashboard.aspx" class="btn-view">← Back to Users</a>
        </div>
    </div>
</asp:Content>
