<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="home.aspx.cs" Inherits="WebApplication1.home" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
<section class="hero-section">
        <div class="hero-overlay">
            <div class="hero-text">
                <h1>Find Your <span>Dream Home</span> Crafted with Passion</h1>
                <p>Discover our premium collection of handcrafted properties in your favorite locations.</p>
            </div>
            
            <div class="search-box">
                <div class="search-grid">
                    <div class="search-item">
                        <label>Location</label>
                        <asp:TextBox ID="txtLocation" runat="server" placeholder="e.g. Rajkot"></asp:TextBox>
                    </div>
                    <div class="search-item">
                        <label>Type</label>
                        <asp:DropDownList ID="ddlType" runat="server">
                            <asp:ListItem>Apartment</asp:ListItem>
                            <asp:ListItem>Villa</asp:ListItem>
                            <asp:ListItem>Office</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="search-item">
                        <asp:Button ID="btnSearch" runat="server" Text="Search Now" CssClass="btn-search" OnClick="btnSearch_Click" />
                    </div>
                </div>
            </div>
        </div>
    </section>
    <section class="properties-container">
    <div class="section-header">
        <h2>Featured <span>Properties</span></h2>
        <p>Explore our latest listings curated just for you.</p>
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
    <section class="stats-bar">
        <div class="stat-item"><h2>50+</h2><p>Years Experience</p></div>
        <div class="stat-item"><h2>1000+</h2><p>Happy Customers</p></div>
        <div class="stat-item"><h2>500+</h2><p>Property Varieties</p></div>
    </section>
</asp:Content>
