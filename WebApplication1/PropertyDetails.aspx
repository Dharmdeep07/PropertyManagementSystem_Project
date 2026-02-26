<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="PropertyDetails.aspx.cs" Inherits="WebApplication1.PropertyDetails" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
    <style>
        /* Slider Layout */
        .details-container { 
            display: grid; 
            grid-template-columns: 1.5fr 1fr; 
            gap: 40px; 
            padding: 40px 5%; 
            background: #fcfaf2; /* Matches your artisan theme */
        }

        .slider-wrapper {
            position: relative;
            width: 100%;
            height: 500px;
            overflow: hidden;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        }

        .slider-container {
            display: flex;
            transition: transform 0.6s cubic-bezier(0.4, 0, 0.2, 1);
            height: 100%;
        }

        .slide {
            min-width: 100%;
            height: 100%;
        }

        .slide img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        /* Interactive Arrows */
        .slider-btn {
            position: absolute;
            top: 50%;
            transform: translateY(-50%);
            background: rgba(255, 255, 255, 0.9);
            border: none;
            width: 50px;
            height: 50px;
            cursor: pointer;
            border-radius: 50%;
            font-size: 20px;
            color: #2563eb;
            z-index: 10;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: 0.3s;
        }

        .slider-btn:hover { background: #2563eb; color: white; }
        .prev { left: 20px; }
        .next { right: 20px; }

        /* Property Info Styling */
        .property-info-card { 
            background: white; 
            padding: 35px; 
            border-radius: 15px; 
            box-shadow: 0 10px 30px rgba(0,0,0,0.05); 
        }

        .price-tag { 
            font-size: 2.2rem; 
            color: #2563eb; 
            font-weight: 700; 
            margin: 15px 0; 
        }

        .specs-grid { 
            display: grid; 
            grid-template-columns: 1fr 1fr; 
            gap: 20px; 
            margin: 25px 0; 
            padding: 20px; 
            background: #f8fafc; 
            border-radius: 12px; 
        }

        @media (max-width: 992px) {
            .details-container { grid-template-columns: 1fr; }
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="details-container">
        <div class="slider-wrapper">
            <div class="slider-container" id="propertySlider">
                <asp:Repeater ID="rptSlider" runat="server">
                    <ItemTemplate>
                        <div class="slide">
                            <img src='<%# ResolveUrl("~/" + Container.DataItem.ToString()) %>' alt="Property Image" />
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
            <button type="button" class="slider-btn prev" onclick="moveSlide(-1)">&#10094;</button>
            <button type="button" class="slider-btn next" onclick="moveSlide(1)">&#10095;</button>
        </div>

        <div class="property-info-card">
            <h1 style="margin:0; font-size: 2rem;"><asp:Label ID="lblTitle" runat="server"></asp:Label></h1>
            <p class="price-tag">₹ <asp:Label ID="lblPrice" runat="server"></asp:Label></p>
            
            <div class="specs-grid">
                <div><small style="color:#64748b">Location</small><br /><strong><asp:Label ID="lblLocation" runat="server"></asp:Label></strong></div>
                <div><small style="color:#64748b">Type</small><br /><strong><asp:Label ID="lblType" runat="server"></asp:Label></strong></div>
                <div><small style="color:#64748b">Area</small><br /><strong><asp:Label ID="lblArea" runat="server"></asp:Label> sqft</strong></div>
                <div><small style="color:#64748b">Config</small><br /><strong><asp:Label ID="lblBHK" runat="server"></asp:Label> BHK</strong></div>
            </div>

            <div style="margin-top: 30px;">
                <h3 style="border-bottom: 2px solid #2563eb; display: inline-block; padding-bottom: 5px;">Description</h3>
                <p style="line-height: 1.7; color: #475569; margin-top: 15px;">
                    <asp:Label ID="lblDesc" runat="server"></asp:Label>
                </p>
            </div>

            <asp:Button ID="btnContact" runat="server" Text="Contact Seller" CssClass="btn-primary" style="width:100%; padding: 15px; margin-top: 20px; background: #2563eb; color:white; border:none; border-radius: 8px; font-weight: 600; cursor:pointer;" />
        </div>
    </div>

    <script>
        let currentIndex = 0;
        const slider = document.getElementById('propertySlider');
        const slides = document.querySelectorAll('.slide');
        const totalSlides = slides.length;

        function moveSlide(direction) {
            currentIndex += direction;

            if (currentIndex >= totalSlides) { currentIndex = 0; }
            if (currentIndex < 0) { currentIndex = totalSlides - 1; }

            const offset = -currentIndex * 100;
            slider.style.transform = `translateX(${offset}%)`;
        }

        // Automatic Sliding every 4 seconds
        let autoSlide = setInterval(() => moveSlide(1), 4000);

        // Reset timer when user manually clicks
        document.querySelectorAll('.slider-btn').forEach(btn => {
            btn.addEventListener('click', () => {
                clearInterval(autoSlide);
                autoSlide = setInterval(() => moveSlide(1), 4000);
            });
        });
    </script>
</asp:Content>
