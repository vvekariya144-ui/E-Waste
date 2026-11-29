<%@ Page Title="EcoWaste - Home" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="E_Waste.Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
         
        .hero-section {
            max-width: 1250px;
            margin: 40px auto;
            padding: 0 20px;
            display: grid;
            grid-template-columns: 1.1fr 0.9fr;
            gap: 40px;
            align-items: center;
        }

        .badge-tag {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: #e8f5e9;
            color: #1b6938;
            padding: 6px 16px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 16px;
        }

        .hero-title {
            font-size: 48px;
            font-weight: 800;
            line-height: 1.15;
            color: #111827;
            margin-bottom: 16px;
        }

        .hero-title span {
            color: #1b6938;
        }

        .hero-desc {
            font-size: 16px;
            color: #4b5563;
            line-height: 1.6;
            margin-bottom: 30px;
        }

        .hero-btns {
            display: flex;
            gap: 16px;
        }

        .btn-pickup {
            background: #1b6938;
            color: #ffffff;
            padding: 14px 28px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 700;
            font-size: 15px;
            border: none;
            cursor: pointer;
            transition: background 0.2s;
        }

        .btn-pickup:hover {
            background: #14532d;
        }

        .btn-price {
            background: #ffffff;
            color: #111827;
            border: 1px solid #d1d5db;
            padding: 14px 28px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
            font-size: 15px;
            cursor: pointer;
            transition: border-color 0.2s;
        }

        .btn-price:hover {
            border-color: #1b6938;
            color: #1b6938;
        }

        /* VECTOR RECYCLING BIN CONTAINER MATCHING FIGMA DESIGN */
        .hero-illustration {
            background: #eef7f0;
            border-radius: 24px;
            height: 380px;
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
            overflow: hidden;
            box-shadow: 0 4px 20px rgba(0,0,0,0.02);
        }

        /* FEATURES GRID */
        .features-grid {
            max-width: 1250px;
            margin: 20px auto 60px;
            padding: 0 20px;
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
        }

        .feature-card {
            background: #ffffff;
            padding: 24px 20px;
            border-radius: 16px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.02);
            border: 1px solid #e5e7eb;
            display: flex;
            align-items: flex-start;
            gap: 16px;
        }

        .feature-icon-circle {
            width: 44px;
            height: 44px;
            min-width: 44px;
            background: #e8f5e9;
            color: #1b6938;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .feature-card h4 {
            font-size: 15px;
            font-weight: 700;
            margin-bottom: 4px;
            color: #111827;
        }

        .feature-card p {
            font-size: 12px;
            color: #6b7280;
            line-height: 1.5;
        }

        /* IMPACT STATS BANNER */
        .stats-banner {
            max-width: 1250px;
            margin: 0 auto 60px;
            background: #1b6938;
            color: #ffffff;
            border-radius: 16px;
            padding: 36px 40px;
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            text-align: center;
        }

        .stat-item h2 {
            font-size: 34px;
            font-weight: 800;
            margin-bottom: 4px;
        }

        .stat-item p {
            font-size: 14px;
            color: #a3cfa7;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- Hero Section -->
    <section class="hero-section">
        <div>
            <div class="badge-tag">
                <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"></polyline></svg>
                Smart E-Waste Recycling
            </div>
            <h1 class="hero-title">Recycle E-Waste,<br /><span>Protect Our Environment</span></h1>
            <p class="hero-desc">Join us in creating a cleaner and greener tomorrow by recycling electronic waste responsibly with free doorstep pickup.</p>
            <div class="hero-btns">
                <asp:Button ID="btnRequestPickup" runat="server" Text="Request Pickup" CssClass="btn-pickup" OnClick="btnRequestPickup_Click" />
                <a href="Services.aspx" class="btn-price">View Price List</a>
            </div>
        </div>

        <!-- Matching PDF Page 1 Vector Graphic -->
        <div class="hero-illustration">
            <svg width="200" height="230" viewBox="0 0 180 210" fill="none" xmlns="http://www.w3.org/2000/svg">
                <!-- Laptop screen sticking out left -->
                <rect x="35" y="25" width="55" height="42" rx="4" fill="#2d3748" transform="rotate(-12 35 25)"/>
                <rect x="40" y="30" width="45" height="32" rx="2" fill="#64748b" transform="rotate(-12 35 25)"/>
                <rect x="58" y="52" width="10" height="8" rx="1" fill="#cbd5e1" transform="rotate(-12 35 25)"/>
                <!-- Phone sticking out right -->
                <rect x="98" y="20" width="28" height="50" rx="5" fill="#1e293b" transform="rotate(10 98 20)"/>
                <rect x="101" y="25" width="22" height="38" rx="2" fill="#38bdf8" transform="rotate(10 98 20)"/>
                <circle cx="112" cy="66" r="2" fill="#94a3b8" transform="rotate(10 98 20)"/>
                <!-- Circuit board piece -->
                <rect x="70" y="15" width="30" height="45" rx="3" fill="#0f766e" transform="rotate(-2 70 15)"/>
                <circle cx="80" cy="30" r="3" fill="#f59e0b"/>
                <circle cx="90" cy="40" r="2" fill="#f59e0b"/>

                <!-- Recycle Bin Container -->
                <rect x="25" y="70" width="130" height="14" rx="4" fill="#14532d"/>
                <path d="M35 84 L145 84 L133 190 C131 198 123 204 114 204 L66 204 C57 204 49 198 47 190 Z" fill="#1b6938"/>
                
                <!-- White Recycle Icon on Front of Bin -->
                <path d="M90 115 L82 132 H90 L85 146 L102 126 H94 L98 115 Z" fill="#ffffff"/>
                <path d="M82 122 C78 126 76 134 80 140" stroke="#ffffff" stroke-width="3" stroke-linecap="round"/>
                <path d="M98 146 C102 142 104 134 100 128" stroke="#ffffff" stroke-width="3" stroke-linecap="round"/>
            </svg>
        </div>
    </section>

    <!-- 4 Features Grid -->
    <section class="features-grid">
        <div class="feature-card">
            <div class="feature-icon-circle">
                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"></polyline></svg>
            </div>
            <div>
                <h4>Easy Doorstep Pickup</h4>
                <p>Book free pickup at your preferred time.</p>
            </div>
        </div>
        <div class="feature-card">
            <div class="feature-icon-circle">
                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><line x1="12" y1="5" x2="12" y2="19"></line><line x1="5" y1="12" x2="19" y2="12"></line></svg>
            </div>
            <div>
                <h4>Safe Eco Disposal</h4>
                <p>Certified green recycling process.</p>
            </div>
        </div>
        <div class="feature-card">
            <div class="feature-icon-circle">
                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"></polygon></svg>
            </div>
            <div>
                <h4>Earn Reward Points</h4>
                <p>Get redeemable points on every recycling.</p>
            </div>
        </div>
        <div class="feature-card">
            <div class="feature-icon-circle">
                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"></circle><path d="M9.09 9a3 3 0 0 1 5.83 1c0 2-3 3-3 3"></path><line x1="12" y1="17" x2="12.01" y2="17"></line></svg>
            </div>
            <div>
                <h4>24/7 Dedicated Support</h4>
                <p>We are here to assist you anytime.</p>
            </div>
        </div>
    </section>

    <!-- Stats Banner -->
    <section class="stats-banner">
        <div class="stat-item">
            <h2>10K+</h2>
            <p>Happy Users</p>
        </div>
        <div class="stat-item">
            <h2>25K+</h2>
            <p>Pickups Completed</p>
        </div>
        <div class="stat-item">
            <h2>120+</h2>
            <p>Recycling Partners</p>
        </div>
        <div class="stat-item">
            <h2>500K+</h2>
            <p>kg Waste Recycled</p>
        </div>
    </section>
</asp:Content>
