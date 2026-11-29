<%@ Page Title="EcoWaste - Services" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeFile="Services.aspx.cs" Inherits="E_Waste.Services" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
         
        .services-container {
            max-width: 1200px;
            margin: 40px auto;
            padding: 0 20px;
        }

        .services-header {
            margin-bottom: 40px;
        }

        .services-header h1 {
            font-size: 36px;
            font-weight: 800;
            color: #111827;
            margin-bottom: 10px;
        }

        .services-header p {
            color: #6b7280;
            font-size: 16px;
        }

        .services-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 24px;
            margin-bottom: 40px;
        }

        .service-card {
            background: #ffffff;
            border-radius: 16px;
            padding: 32px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.02);
            border: 1px solid #e5e7eb;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .service-title {
            display: flex;
            align-items: center;
            gap: 14px;
            margin-bottom: 12px;
        }

        .service-icon-box {
            width: 44px;
            height: 44px;
            background: #e8f5e9;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #1b6938;
        }

        .service-title h3 {
            font-size: 20px;
            font-weight: 800;
            color: #111827;
        }

        .service-subtitle {
            font-size: 13px;
            color: #6b7280;
            margin-top: 2px;
        }

        .service-list {
            list-style: none;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 12px;
            margin: 24px 0;
            font-size: 13px;
            color: #374151;
            font-weight: 500;
        }

        .service-list li {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .btn-service {
            background: #1b6938;
            color: #ffffff;
            padding: 12px 24px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 700;
            font-size: 14px;
            align-self: flex-start;
            border: none;
            cursor: pointer;
            transition: background 0.2s;
        }

        .btn-service:hover {
            background: #14532d;
        }

        .enterprise-box {
            background: #e8f5e9;
            padding: 30px 40px;
            border-radius: 16px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .enterprise-box h3 {
            font-size: 18px;
            font-weight: 800;
            color: #1b6938;
            margin-bottom: 4px;
        }

        .enterprise-box p {
            font-size: 14px;
            color: #4b5563;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="services-container">
        <div class="services-header">
            <h1>Our Recycling & Disposal Services</h1>
            <p>We provide eco-friendly electronic waste disposal solutions for individuals, businesses, and industrial partners.</p>
        </div>

        <div class="services-grid">
            <!-- Service 1 -->
            <div class="service-card">
                <div>
                    <div class="service-title">
                        <div class="service-icon-box">
                            <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="1" y="3" width="15" height="13"></rect><polygon points="16 8 20 8 23 11 23 16 16 16 16 8"></polygon><circle cx="5.5" cy="18.5" r="2.5"></circle><circle cx="18.5" cy="18.5" r="2.5"></circle></svg>
                        </div>
                        <div>
                            <h3>Doorstep E-Waste Pickup</h3>
                            <div class="service-subtitle">For Residential Users & Households</div>
                        </div>
                    </div>
                    <p style="font-size:14px; color:#4b5563; line-height:1.6;">Schedule convenient, hassle-free pickup right from your home. Our verified logistics team arrives at your chosen time slot.</p>
                    <ul class="service-list">
                        <li><svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="#1b6938" stroke-width="3"><polyline points="20 6 9 17 4 12"></polyline></svg> Instant Instant Cash/Point Valuation</li>
                        <li><svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="#1b6938" stroke-width="3"><polyline points="20 6 9 17 4 12"></polyline></svg> Flexible Time Slots</li>
                        <li><svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="#1b6938" stroke-width="3"><polyline points="20 6 9 17 4 12"></polyline></svg> Free Pickup Above Threshold</li>
                        <li><svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="#1b6938" stroke-width="3"><polyline points="20 6 9 17 4 12"></polyline></svg> Certified Safe Transport</li>
                    </ul>
                </div>
                <a href="AddEWaste.aspx" class="btn-service">Book Household Pickup</a>
            </div>

            <!-- Service 2 -->
            <div class="service-card">
                <div>
                    <div class="service-title">
                        <div class="service-icon-box">
                            <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="4" y="2" width="16" height="20" rx="2" ry="2"></rect><line x1="9" y1="6" x2="9" y2="6.01"></line><line x1="15" y1="6" x2="15" y2="6.01"></line><line x1="9" y1="10" x2="9" y2="10.01"></line><line x1="15" y1="10" x2="15" y2="10.01"></line><line x1="9" y1="14" x2="9" y2="14.01"></line><line x1="15" y1="14" x2="15" y2="14.01"></line></svg>
                        </div>
                        <div>
                            <h3>Corporate & IT Bulk Disposal</h3>
                            <div class="service-subtitle">For Offices, IT Parks & Enterprises</div>
                        </div>
                    </div>
                    <p style="font-size:14px; color:#4b5563; line-height:1.6;">Custom bulk recycling solutions for IT infrastructure decommissioning. We manage mass disposal of obsolete servers & hardware.</p>
                    <ul class="service-list">
                        <li><svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="#1b6938" stroke-width="3"><polyline points="20 6 9 17 4 12"></polyline></svg> Green Recycling Certificates</li>
                        <li><svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="#1b6938" stroke-width="3"><polyline points="20 6 9 17 4 12"></polyline></svg> On-Site Audit & Asset Valuation</li>
                        <li><svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="#1b6938" stroke-width="3"><polyline points="20 6 9 17 4 12"></polyline></svg> Dedicated Logistics Fleet</li>
                        <li><svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="#1b6938" stroke-width="3"><polyline points="20 6 9 17 4 12"></polyline></svg> Tax & Environmental Compliance</li>
                    </ul>
                </div>
                <a href="HelpSupport.aspx" class="btn-service">Request Corporate Quote</a>
            </div>

            <!-- Service 3 -->
            <div class="service-card">
                <div>
                    <div class="service-title">
                        <div class="service-icon-box">
                            <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="11" width="18" height="11" rx="2" ry="2"></rect><path d="M7 11V7a5 5 0 0 1 10 0v4"></path></svg>
                        </div>
                        <div>
                            <h3>Certified Data Destruction</h3>
                            <div class="service-subtitle">Hard Drive Degaussing & Physical Shredding</div>
                        </div>
                    </div>
                    <p style="font-size:14px; color:#4b5563; line-height:1.6;">Ensure your confidential personal or business data never leaks. We perform DOD-compliant magnetic degaussing & physical shredding.</p>
                    <ul class="service-list">
                        <li><svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="#1b6938" stroke-width="3"><polyline points="20 6 9 17 4 12"></polyline></svg> Serialized Destruction Reports</li>
                        <li><svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="#1b6938" stroke-width="3"><polyline points="20 6 9 17 4 12"></polyline></svg> DOD 5220.22-M Compliance</li>
                        <li><svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="#1b6938" stroke-width="3"><polyline points="20 6 9 17 4 12"></polyline></svg> Video Verified Shredding</li>
                        <li><svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="#1b6938" stroke-width="3"><polyline points="20 6 9 17 4 12"></polyline></svg> On-Site Option Available</li>
                    </ul>
                </div>
                <a href="HelpSupport.aspx" class="btn-service">Inquire Data Wiping</a>
            </div>

            <!-- Service 4 -->
            <div class="service-card">
                <div>
                    <div class="service-title">
                        <div class="service-icon-box">
                            <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><path d="M20 12a8 8 0 1 1-2.4-5.7L20 9"></path><polyline points="15 9 20 9 20 4"></polyline></svg>
                        </div>
                        <div>
                            <h3>Industrial Recycler Network</h3>
                            <div class="service-subtitle">Authorized Processing Facilities</div>
                        </div>
                    </div>
                    <p style="font-size:14px; color:#4b5563; line-height:1.6;">We connect collected scrap directly with government-authorized pollution control board recyclers. Extracted precious metals safely.</p>
                    <ul class="service-list">
                        <li><svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="#1b6938" stroke-width="3"><polyline points="20 6 9 17 4 12"></polyline></svg> Pollution Control Board Approved</li>
                        <li><svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="#1b6938" stroke-width="3"><polyline points="20 6 9 17 4 12"></polyline></svg> Zero Toxic Chemical Leaching</li>
                        <li><svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="#1b6938" stroke-width="3"><polyline points="20 6 9 17 4 12"></polyline></svg> Full Circular Economy Loop</li>
                        <li><svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="#1b6938" stroke-width="3"><polyline points="20 6 9 17 4 12"></polyline></svg> Traceable Chain of Custody</li>
                    </ul>
                </div>
                <a href="HelpSupport.aspx" class="btn-service">Partner With Us</a>
            </div>
        </div>

        <div class="enterprise-box">
            <div>
                <h3>Need a custom e-waste management plan for your organization?</h3>
                <p>Contact our specialized team for on-site audits and enterprise agreements.</p>
            </div>
            <a href="HelpSupport.aspx" class="btn-service">Talk to Specialist</a>
        </div>
    </div>
</asp:Content>
