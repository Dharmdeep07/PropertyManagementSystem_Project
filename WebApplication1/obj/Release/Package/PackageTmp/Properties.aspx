<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Properties.aspx.cs" Inherits="WebApplication1.Properties" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <section class="properties-container">
        <div class="section-header">
            <h2><asp:Literal ID="litTitle" runat="server">All Properties</asp:Literal></h2>
            <asp:Label ID="lblStatusMsg" runat="server" CssClass="status-info"></asp:Label>
        </div>

        <div class="property-grid">
            <asp:Repeater ID="rptProperties" runat="server">
                <ItemTemplate>
                    <div class="property-card">
                        <div class="card-image">
                            <img src='<%# Eval("image").ToString().Split('|')[0] %>' alt='<%# Eval("title") %>' />
                            <span class="property-tag"><%# Eval("property_type") %></span>
                        </div>
                        <div class="card-content">
                            <h3><%# Eval("title") %></h3>
                            <p class="location">📍 <%# Eval("location") %></p>
                            <div class="card-details">
                                <span>🛏️ <%# Eval("bedrooms") %> BHK</span>
                                <span>📏 <%# Eval("area") %> sqft</span>
                            </div>
                            <div class="card-footer-price">
                                <span class="price">₹ <%# string.Format("{0:N0}", Eval("price")) %></span>
                                <asp:HyperLink ID="lnkView" runat="server" NavigateUrl='<%# "PropertyDetails.aspx?id=" + Eval("Id") %>' CssClass="btn-view">Details</asp:HyperLink>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </section>
</asp:Content>
