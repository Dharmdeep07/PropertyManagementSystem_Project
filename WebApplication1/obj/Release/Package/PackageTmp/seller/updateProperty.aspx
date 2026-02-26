<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="updateProperty.aspx.cs" Inherits="WebApplication1.seller.updateProperty" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
    <link href="insert.css" rel="stylesheet" />
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="form-container">
        <div class="add-card">
            <h2>Update <span>Property Details</span></h2>
            
            <div class="form-grid">
                <div class="form-group full-width">
                    <label>Property Title</label>
                    <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label>Price (₹)</label>
                    <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label>Location</label>
                    <asp:TextBox ID="txtLocation" runat="server" CssClass="form-control"></asp:TextBox>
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
                    <asp:TextBox ID="txtBedrooms" runat="server" CssClass="form-control"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label>Area (sqft)</label>
                    <asp:TextBox ID="txtArea" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
                <div class="form-group full-width">
                    <label>Description</label>
                    <asp:TextBox ID="txtDesc" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label>Current Thumbnail</label><br />
                    <asp:Image ID="imgCurrent" runat="server" Width="150px" Style="border-radius: 8px; margin-top:10px;" />
                </div>

                <div class="form-group">
                    <label>Change Thumbnail (Optional)</label>
                    <asp:FileUpload ID="fuThumbnail" runat="server" CssClass="form-control" />
                </div>
            </div>

            <asp:Button ID="btnUpdate" runat="server" Text="Save Changes" OnClick="btnUpdate_Click" CssClass="btn-submit" />
            <asp:Label ID="lblMsg" runat="server" CssClass="error-msg"></asp:Label>
        </div>
    </div>
</asp:Content>
