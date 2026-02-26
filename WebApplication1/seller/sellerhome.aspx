<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="sellerhome.aspx.cs" Inherits="WebApplication1.seller.sellerhome" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
<section class="seller-hero">
        <div class="hero-content">
            <h1>Manage Your <span>Property Portfolio</span></h1>
            <p>Reach thousands of potential buyers by keeping your listings up to date.</p>
            <asp:HyperLink ID="lnkAdd" runat="server" NavigateUrl="addProperty.aspx" CssClass="btn-primary-large">Add New Property</asp:HyperLink>
        </div>
    </section>

    <section class="properties-container">
        <div class="section-header">
            <h2>Your <span>Current Listings</span></h2>
        </div>

        <div class="property-grid">
            <asp:Repeater ID="rptMyProperties" runat="server">
                <ItemTemplate>
                    <div class="property-card seller-card">
                        <div class="card-image">
                            <img src='<%# ResolveUrl("~/" + Eval("image").ToString().Split('|')[0]) %>' alt="Property" />
                            <span class="status-tag"><%# Eval("status") %></span>
                        </div>
                        <div class="card-content">
                            <h3><%# Eval("title") %></h3>
                            <p class="location">📍 <%# Eval("location") %></p>
                            <div class="card-footer-price">
                                <span class="price">₹ <%# string.Format("{0:N0}", Eval("price")) %></span>
                            </div>
                            <div class="seller-actions">
                                <asp:HyperLink ID="lnkUpdate" runat="server" 
                                    NavigateUrl='<%# "updateProperty.aspx?id=" + Eval("Id") %>' 
                                    CssClass="btn-edit">Update</asp:HyperLink>
                                
                                <asp:LinkButton ID="btnDelete" runat="server" 
                                    OnClientClick="return confirm('Are you sure you want to delete this listing?');"
                                    CommandArgument='<%# Eval("Id") %>' 
                                    OnCommand="btnDelete_Command" 
                                    CssClass="btn-delete">Delete</asp:LinkButton>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </section>
</asp:Content>
