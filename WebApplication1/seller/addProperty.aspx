<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="addProperty.aspx.cs" Inherits="WebApplication1.seller.addProperty" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
    <link href="insert.css" rel="stylesheet" />
    <style>
        .form-container { display: flex; justify-content: center; padding: 40px 20px; background: #fcfaf2; }
        .add-card { background: white; padding: 40px; border-radius: 15px; box-shadow: 0 10px 25px rgba(0,0,0,0.05); width: 100%; max-width: 700px; }
        .form-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; }
        .full-width { grid-column: span 2; }
        .btn-submit { background: #2563eb; color: white; padding: 15px; border: none; border-radius: 8px; font-weight: 600; cursor: pointer; width: 100%; margin-top: 20px; }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="form-container">
        <div class="add-card">
            <h2 style="margin-bottom: 25px;">List Your <span>Property</span></h2>
            
            <div class="form-grid">
                <div class="form-group full-width">
                    <label>Property Title</label>
                    <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" placeholder="e.g. Luxury 3BHK Villa"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label>Price (₹)</label>
                    <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control" TextMode="Number"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label>Location</label>
                    <asp:TextBox ID="txtLocation" runat="server" CssClass="form-control" placeholder="e.g. Gondal"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label>Property Type</label>
                    <asp:DropDownList ID="ddlPropType" runat="server" CssClass="form-control">
                        <asp:ListItem>House</asp:ListItem>
                        <asp:ListItem>Flat</asp:ListItem>
                        <asp:ListItem>Villa</asp:ListItem>
                        <asp:ListItem>Office</asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div class="form-group">
                    <label>Listing Type</label>
                    <asp:DropDownList ID="ddlType" runat="server" CssClass="form-control">
                        <asp:ListItem Value="sell">For Sale</asp:ListItem>
                        <asp:ListItem Value="rent">For Rent</asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div class="form-group">
                    <label>Bedrooms (BHK)</label>
                    <asp:TextBox ID="txtBedrooms" runat="server" CssClass="form-control" placeholder="e.g. 3"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label>Area (sqft)</label>
                    <asp:TextBox ID="txtArea" runat="server" CssClass="form-control"></asp:TextBox>
                </div>

                <div class="form-group full-width">
                    <label>Description</label>
                    <asp:TextBox ID="txtDesc" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4"></asp:TextBox>
                </div>
                    <div class="form-group full-width">
                        <label>Step 1: Main Thumbnail Image (Required)</label>
                        <asp:FileUpload ID="fuThumbnail" runat="server" CssClass="form-control" />
                        <small style="color: var(--text-muted)">This image will be shown on the home page cards.</small>
                    </div>
    
                <div class="form-group full-width">
                    <label>Step 2: Property Gallery (Up to 4 additional photos)</label>
                    <asp:FileUpload ID="fuGallery" runat="server" AllowMultiple="true" CssClass="form-control" />
                    <small style="color: var(--text-muted)">Select up to 4 more photos for the details slider.</small>
                    </div>
                </div>

            <asp:Button ID="btnAdd" runat="server" Text="Publish Property" OnClick="btnAdd_Click" CssClass="btn-submit" />
            <asp:Label ID="lblMsg" runat="server" CssClass="error-msg"></asp:Label>
        </div>
    </div>
</asp:Content>
