<%@ Page Title="EcoWaste - About Us" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeFile="About.aspx.cs" Inherits="E_Waste.About" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        
        .about-container {
            max-width: 1200px;
            margin: 40px auto;
            padding: 0 20px;
        }

        .hero-banner {
            background: #1b6938;
            color: #ffffff;
            border-radius: 20px;
            padding: 50px 40px;
            margin-bottom: 40px;
        }

        .hero-banner h1 {
            font-size: 38px;
            font-weight: 800;
            margin-bottom: 16px;
        }

        .hero-banner p {
            font-size: 16px;
            color: #d1e7d3;
            max-width: 750px;
            line-height: 1.6;
            margin-bottom: 24px;
        }

        .certified-badge {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: rgba(255, 255, 255, 0.15);
            padding: 8px 18px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: 600;
            color: #ffffff;
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
            margin-bottom: 50px;
        }

        .stat-card {
            background: #ffffff;
            padding: 24px;
            border-radius: 16px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.02);
            border: 1px solid #e5e7eb;
        }

        .stat-card .label {
            font-size: 12px;
            color: #6b7280;
            margin-bottom: 6px;
        }

        .stat-card .val {
            font-size: 28px;
            font-weight: 800;
            color: #111827;
        }

        .principles-section {
            margin-bottom: 50px;
        }

        .section-title {
            font-size: 24px;
            font-weight: 800;
            margin-bottom: 24px;
            color: #111827;
        }

        .principles-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 24px;
        }

        .principle-card {
            background: #ffffff;
            padding: 28px;
            border-radius: 16px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.02);
            border: 1px solid #e5e7eb;
        }

        .principle-card h4 {
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 17px;
            font-weight: 700;
            margin-bottom: 12px;
            color: #111827;
        }

        .principle-card p {
            font-size: 14px;
            color: #4b5563;
            line-height: 1.6;
        }

        .cta-banner {
            background: #e8f5e9;
            padding: 36px 40px;
            border-radius: 16px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .cta-banner h3 {
            font-size: 20px;
            font-weight: 800;
            color: #1b6938;
            margin-bottom: 6px;
        }

        .cta-banner p {
            color: #4b5563;
            font-size: 14px;
        }

        .btn-schedule {
            background: #1b6938;
            color: #ffffff;
            padding: 14px 28px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 700;
            font-size: 14px;
            transition: background 0.2s;
        }

        .btn-schedule:hover {
            background: #14532d;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="about-container">
        <!-- Hero Header -->
        <div class="hero-banner">
            <h1>Driving Sustainable E-Waste Management</h1>
            <p>At EcoWaste, we simplify electronic waste disposal by connecting households and businesses directly with certified recyclers—turning old electronics into sustainable environmental impact.</p>
            <div class="certified-badge"><svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"></polyline></svg> 100% Certified Recycling</div>
        </div>

        <!-- 4 Stats Cards -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="label">Recycled E-Waste</div>
                <div class="val">10,000+ kg</div>
            </div>
            <div class="stat-card">
                <div class="label">Satisfied Households</div>
                <div class="val">25,000+</div>
            </div>
            <div class="stat-card">
                <div class="label">Verified Recyclers</div>
                <div class="val">120+ Partners</div>
            </div>
            <div class="stat-card">
                <div class="label">Carbon Offset</div>
                <div class="val">500,000+ kg</div>
            </div>
        </div>

        <!-- Guiding Principles -->
        <div class="principles-section">
            <h2 class="section-title">Our Core Guiding Principles</h2>
            <div class="principles-grid">
                <div class="principle-card">
                    <h4>
                        <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="#1b6938" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><path d="M20 12a8 8 0 1 1-2.4-5.7L20 9"></path><polyline points="15 9 20 9 20 4"></polyline></svg>
                        Responsible Recycling
                    </h4>
                    <p>We follow zero-landfill policies, ensuring all collected materials are processed safely through toxic-free, scientific shredding.</p>
                </div>
                <div class="principle-card">
                    <h4>
                        <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="#d97706" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"></polygon></svg>
                        Fair Value & Rewards
                    </h4>
                    <p>Users receive transparent price estimations and redeemable reward points on every scrap item handed over to our doorstep team.</p>
                </div>
                <div class="principle-card">
                    <h4>
                        <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="#1b6938" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="1" y="3" width="15" height="13"></rect><polygon points="16 8 20 8 23 11 23 16 16 16 16 8"></polygon><circle cx="5.5" cy="18.5" r="2.5"></circle><circle cx="18.5" cy="18.5" r="2.5"></circle></svg>
                        Hassle-Free Doorstep Pickup
                    </h4>
                    <p>Schedule convenient pickup time slots right from your dashboard. Our logistics team handles the rest safely.</p>
                </div>
            </div>
        </div>

        <!-- CTA Banner -->
        <div class="cta-banner">
            <div>
                <h3>Ready to Recycle Your Electronic Waste?</h3>
                <p>Join thousands of households making an environmental impact today.</p>
            </div>
            <a href="AddEWaste.aspx" class="btn-schedule">Schedule Pickup Now</a>
        </div>
    </div>
</asp:Content>
