<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="aboutUs.aspx.cs" Inherits="WebApplication1.aboutUs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
        <meta charset="utf-8" />
<title>About Us | Property Management System</title>
<meta name="viewport" content="width=device-width, initial-scale=1" />

<!-- Google Font -->
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet" />

<!-- AOS Animation -->
<link href="https://unpkg.com/aos@2.3.1/dist/aos.css" rel="stylesheet" />

<style>
    :root {
        --primary: #2563eb;
        --secondary: #0f172a;
        --bg: #f8fafc;
        --card: #ffffff;
    }
    * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Poppins', sans-serif; }
    body { background: var(--bg); color: #334155; }

    /* Hero */
    .hero {
        background: linear-gradient(135deg, rgba(37,99,235,0.95), rgba(15,23,42,0.95)),
                    url('https://images.unsplash.com/photo-1560518883-ce09059eeffa') center/cover;
        color: #fff;
        padding: 120px 20px;
        text-align: center;
    }
    .hero h1 { font-size: 3rem; margin-bottom: 15px; }
    .hero p { max-width: 760px; margin: auto; }

    /* Stats */
    .stats {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
        gap: 25px;
        padding: 80px 8%;
        margin-top: -60px;
    }
    .stat-card {
        background: var(--card);
        border-radius: 18px;
        padding: 35px 20px;
        text-align: center;
        box-shadow: 0 25px 40px rgba(0,0,0,0.08);
        transition: transform 0.4s ease;
    }
    .stat-card:hover { transform: translateY(-10px); }
    .stat-card h2 { font-size: 2.5rem; color: var(--primary); }

    /* About */
    .about {
        padding: 90px 10%;
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
        gap: 60px;
        align-items: center;
    }

    /* Partners */
    .partners { padding: 90px 8%; background: #eef2ff; }
    .partners h2 { text-align: center; font-size: 2.4rem; margin-bottom: 60px; }
    .partner-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
        gap: 40px;
    }
    .partner-card {
        background: var(--card);
        padding: 35px;
        border-radius: 18px;
        text-align: center;
        box-shadow: 0 30px 50px rgba(0,0,0,0.1);
        transition: all 0.4s ease;
    }
    .partner-card:hover { transform: translateY(-12px) scale(1.02); }
    .partner-card img {
        width: 120px; height: 120px; border-radius: 50%;
        border: 4px solid var(--primary); margin-bottom: 15px;
    }

    footer {
        background: var(--secondary);
        color: #cbd5f5;
        text-align: center;
        padding: 25px;
    }
</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
        <!-- Hero -->
    <section class="hero" data-aos="fade-down">
        <h1>About Our Property Management System</h1>
        <p>Enterprise-grade ASP.NET Web Application for buying, selling, and renting properties.</p>
    </section>

    <!-- Stats (Server Controls) -->
    <section class="stats">
        <div class="stat-card" data-aos="zoom-in">
            <h2><asp:Label ID="lblSold" runat="server" Text="1250"></asp:Label></h2>
            <p>Properties Sold</p>
        </div>
        <div class="stat-card" data-aos="zoom-in" data-aos-delay="150">
            <h2><asp:Label ID="lblInteractions" runat="server" Text="3200"></asp:Label></h2>
            <p>Total Interactions</p>
        </div>
        <div class="stat-card" data-aos="zoom-in" data-aos-delay="300">
            <h2><asp:Label ID="lblListings" runat="server" Text="850"></asp:Label></h2>
            <p>Active Listings</p>
        </div>
        <div class="stat-card" data-aos="zoom-in" data-aos-delay="450">
            <h2>24/7</h2>
            <p>Customer Support</p>
        </div>
    </section>

    <!-- About -->
    <section class="about">
        <div data-aos="fade-right">
            <h2>Who We Are</h2>
            <p>
                This Property Management System is built as an ASP.NET Web Application
                focusing on performance, security, and real-world scalability.
            </p>
        </div>
        <div data-aos="fade-left">
            <img src="https://images.unsplash.com/photo-1582407947304-fd86f028f716" style="width:100%;border-radius:20px;" />
        </div>
    </section>

    <!-- Partners -->
    <section class="partners">
        <h2 data-aos="fade-up">Developers</h2>
        <div class="partner-grid">
            <div class="partner-card" data-aos="flip-left">
                <img src="https://i.pravatar.cc/150?img=12" />
                <h3>Jainil Paladiya</h3>
                <strong>UI/UX & Admin Panel Manager</strong>
                <p>Designs professional interfaces and manages admin workflows</p>
            </div>
            <div class="partner-card" data-aos="flip-right">
                <img src="https://media2.dev.to/dynamic/image/width=800%2Cheight=%2Cfit=scale-down%2Cgravity=auto%2Cformat=auto/https%3A%2F%2Fwww.gravatar.com%2Favatar%2F2c7d99fe281ecd3bcd65ab915bac6dd5%3Fs%3D250" />
                <h3>Dharmdeep Vala</h3>
                <strong>Database & Client-Side Lead</strong>
                <p>Architects database logic and client-side & admin panel developer.</p>
            </div>
        </div>
    </section>

   <!-- <footer>
        © 2026 Property Management System | ASP.NET Web Application
    </footer>
    -->

<script src="https://unpkg.com/aos@2.3.1/dist/aos.js"></script>
<script>AOS.init({ duration: 1200, once: true });</script>


</asp:Content>
