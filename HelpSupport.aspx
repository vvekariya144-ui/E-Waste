<%@ Page Title="EcoWaste - Help & Support" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeFile="HelpSupport.aspx.cs" Inherits="E_Waste.HelpSupport" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
  
        .portal-wrapper {
            background-color: #f8faf8;
            flex: 1;
            display: flex;
            padding: 30px 40px;
        }

        .portal-layout {
            max-width: 1300px;
            width: 100%;
            margin: 0 auto;
            display: grid;
            grid-template-columns: 240px 1fr;
            gap: 30px;
            align-items: stretch;
        }

        .sidebar {
            background: #ffffff;
            border-radius: 16px;
            padding: 24px 16px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.02);
            border: 1px solid #e5e7eb;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            height: 100%;
        }

        .sidebar-menu {
            display: flex;
            flex-direction: column;
            gap: 6px;
        }

        .sidebar-link {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 12px 16px;
            border-radius: 10px;
            text-decoration: none;
            color: #4b5563;
            font-size: 14px;
            font-weight: 500;
        }

        .sidebar-link:hover, .sidebar-link.active {
            background: #e8f5e9;
            color: #1b6938;
            font-weight: 700;
        }

        .sidebar-link.active svg {
            stroke: #1b6938;
        }

        .sidebar-logout {
            color: #dc2626;
            font-weight: 600;
        }

        .portal-content {
            display: flex;
            flex-direction: column;
            gap: 24px;
        }

        .page-header h2 {
            font-size: 26px;
            font-weight: 800;
            color: #111827;
        }

        .page-header p {
            color: #6b7280;
            font-size: 14px;
        }

        .contact-cards-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
        }

        .contact-card {
            background: #ffffff;
            border-radius: 16px;
            padding: 24px;
            border: 1px solid #e5e7eb;
            display: flex;
            align-items: center;
            gap: 16px;
        }

        .contact-icon {
            width: 48px;
            height: 48px;
            background: #e8f5e9;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #1b6938;
        }

        .contact-card h4 {
            font-size: 15px;
            font-weight: 700;
            color: #111827;
        }

        .contact-card p {
            font-size: 13px;
            color: #6b7280;
        }

        .faq-card {
            background: #ffffff;
            border-radius: 16px;
            padding: 28px;
            border: 1px solid #e5e7eb;
        }

        .faq-title {
            font-size: 18px;
            font-weight: 800;
            margin-bottom: 20px;
            color: #111827;
        }

        .faq-item {
            border: 1px solid #e5e7eb;
            border-radius: 10px;
            padding: 16px 20px;
            margin-bottom: 12px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            font-size: 14px;
            font-weight: 600;
            color: #111827;
            cursor: pointer;
            transition: border-color 0.2s;
        }

        .faq-item:hover {
            border-color: #1b6938;
        }

        .still-box {
            background: #e8f5e9;
            border-radius: 12px;
            padding: 20px 24px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 24px;
            border: 1px solid #c8e6c9;
        }

        .still-box h4 {
            font-size: 15px;
            font-weight: 800;
            color: #1b6938;
        }

        .still-box p {
            font-size: 13px;
            color: #4b5563;
        }

        .btn-contact-us {
            padding: 10px 24px;
            background: #1b6938;
            color: #ffffff;
            border: none;
            border-radius: 8px;
            font-weight: 700;
            font-size: 13px;
            cursor: pointer;
            text-decoration: none;
            transition: background 0.2s;
        }

        .btn-contact-us:hover {
            background: #14532d;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="portal-wrapper">
        <div class="portal-layout">
            <!-- Sidebar -->
            <aside class="sidebar">
                <div class="sidebar-menu">
                    <a href="UserDashboard.aspx" class="sidebar-link">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="3" width="7" height="7"></rect><rect x="14" y="3" width="7" height="7"></rect><rect x="14" y="14" width="7" height="7"></rect><rect x="3" y="14" width="7" height="7"></rect></svg>
                        Dashboard
                    </a>
                    <a href="AddEWaste.aspx" class="sidebar-link">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"></circle><line x1="12" y1="8" x2="12" y2="16"></line><line x1="8" y1="12" x2="16" y2="12"></line></svg>
                        Add E-Waste
                    </a>
                    <a href="MyRequests.aspx" class="sidebar-link">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path><polyline points="14 2 14 8 20 8"></polyline><line x1="16" y1="13" x2="8" y2="13"></line><line x1="16" y1="17" x2="8" y2="17"></line></svg>
                        My Requests
                    </a>
                    <a href="RecyclingHistory.aspx" class="sidebar-link">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M20 12a8 8 0 1 1-2.4-5.7L20 9"></path><polyline points="15 9 20 9 20 4"></polyline></svg>
                        Recycling History
                    </a>
                    <a href="ProfileSettings.aspx" class="sidebar-link">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="3"></circle><path d="M19.4 15a1.65 1.65 0 0 0 .33 1.82l.06.06a2 2 0 0 1 0 2.83 2 2 0 0 1-2.83 0l-.06-.06a1.65 1.65 0 0 0-1.82-.33 1.65 1.65 0 0 0-1 1.51V21a2 2 0 0 1-2 2 2 2 0 0 1-2-2v-.09A1.65 1.65 0 0 0 9 19.4a1.65 1.65 0 0 0-1.82.33l-.06.06a2 2 0 0 1-2.83 0 2 2 0 0 1 0-2.83l.06-.06a1.65 1.65 0 0 0 .33-1.82 1.65 1.65 0 0 0-1.51-1H3a2 2 0 0 1-2-2 2 2 0 0 1 2-2h.09A1.65 1.65 0 0 0 4.6 9a1.65 1.65 0 0 0-.33-1.82l-.06-.06a2 2 0 0 1 0-2.83 2 2 0 0 1 2.83 0l.06.06a1.65 1.65 0 0 0 1.82.33H9a1.65 1.65 0 0 0 1-1.51V3a2 2 0 0 1 2-2 2 2 0 0 1 2 2v.09a1.65 1.65 0 0 0 1 1.51 1.65 1.65 0 0 0 1.82-.33l.06-.06a2 2 0 0 1 2.83 0 2 2 0 0 1 0 2.83l-.06.06a1.65 1.65 0 0 0-.33 1.82V9a1.65 1.65 0 0 0 1.51 1H21a2 2 0 0 1 2 2 2 2 0 0 1-2 2h-.09a1.65 1.65 0 0 0-1.51 1z"></path></svg>
                        Profile Settings
                    </a>
                    <a href="HelpSupport.aspx" class="sidebar-link active">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#1b6938" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"></circle><path d="M9.09 9a3 3 0 0 1 5.83 1c0 2-3 3-3 3"></path><line x1="12" y1="17" x2="12.01" y2="17"></line></svg>
                        Help & Support
                    </a>
                </div>
                <a href="Login.aspx" class="sidebar-link sidebar-logout">
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#dc2626" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"></path><polyline points="16 17 21 12 16 7"></polyline><line x1="21" y1="12" x2="9" y2="12"></line></svg>
                    Logout
                </a>
            </aside>

            <!-- Main Support Content -->
            <main class="portal-content">
                <div class="page-header">
                    <h2>Help & Support</h2>
                    <p>Find answers to common questions or reach out to our dedicated support team.</p>
                </div>

                <div class="contact-cards-grid">
                    <div class="contact-card">
                        <div class="contact-icon"><svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72 12.84 12.84 0 0 0 .7 2.81 2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45 12.84 12.84 0 0 0 2.81.7A2 2 0 0 1 22 16.92z"></path></svg></div>
                        <div>
                            <h4>Call Us</h4>
                            <p>+91 1800 123 4567</p>
                        </div>
                    </div>

                    <div class="contact-card">
                        <div class="contact-icon"><svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"></path><polyline points="22,6 12,13 2,6"></polyline></svg></div>
                        <div>
                            <h4>Email Us</h4>
                            <p>support@ewastecore.org</p>
                        </div>
                    </div>

                    <div class="contact-card">
                        <div class="contact-icon"><svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M21 11.5a8.38 8.38 0 0 1-.9 3.8 8.5 8.5 0 0 1-7.6 4.7 8.38 8.38 0 0 1-3.8-.9L3 21l1.9-5.7a8.38 8.38 0 0 1-.9-3.8 8.5 8.5 0 0 1 4.7-7.6 8.38 8.38 0 0 1 3.8-.9h.5a8.48 8.48 0 0 1 8 8v.5z"></path></svg></div>
                        <div>
                            <h4>WhatsApp Chat</h4>
                            <p>Chat with Support</p>
                        </div>
                    </div>
                </div>

                <div class="faq-card">
                    <h3 class="faq-title">Frequently Asked Questions</h3>

                    <div class="faq-item">
                        <span>How do I schedule an e-waste pickup?</span>
                        <span>&rsaquo;</span>
                    </div>
                    <div class="faq-item">
                        <span>What items are accepted for eco-friendly recycling?</span>
                        <span>&rsaquo;</span>
                    </div>
                    <div class="faq-item">
                        <span>How are reward points and estimated cash prices calculated?</span>
                        <span>&rsaquo;</span>
                    </div>
                    <div class="faq-item">
                        <span>Can I reschedule or cancel my existing pickup request?</span>
                        <span>&rsaquo;</span>
                    </div>
                    <div class="faq-item">
                        <span>Is there any pickup fee or service charge?</span>
                        <span>&rsaquo;</span>
                    </div>

                    <div class="still-box">
                        <div>
                            <h4>Still have questions?</h4>
                            <p>Our customer support team is available 24/7 to assist you.</p>
                        </div>
                        <a href="mailto:support@ewastecore.org" class="btn-contact-us">Contact Us</a>
                    </div>
                </div>
            </main>
        </div>
    </div>
</asp:Content>
