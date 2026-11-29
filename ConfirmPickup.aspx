<%@ Page Title="EcoWaste - Confirm Pickup Booking" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeFile="ConfirmPickup.aspx.cs" Inherits="E_Waste.ConfirmPickup" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
         
        .modal-card {
            max-width: 580px;
            margin: 50px auto;
            background: #ffffff;
            border-radius: 20px;
            padding: 36px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.08);
            border: 1px solid #e5e7eb;
        }

        .modal-top {
            display: flex;
            align-items: center;
            gap: 16px;
            margin-bottom: 24px;
        }

        .check-circle {
            width: 44px;
            height: 44px;
            background: #e8f5e9;
            color: #1b6938;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .modal-top h2 {
            font-size: 20px;
            font-weight: 800;
            color: #111827;
        }

        .modal-top p {
            font-size: 13px;
            color: #6b7280;
        }

        .item-summary-box {
            background: #f9fafb;
            padding: 16px;
            border-radius: 12px;
            border: 1px solid #e5e7eb;
            display: flex;
            align-items: center;
            gap: 16px;
            margin-bottom: 20px;
        }

        .item-icon {
            width: 40px;
            height: 40px;
            background: #e8f5e9;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #1b6938;
        }

        .item-summary-box h4 {
            font-size: 15px;
            font-weight: 700;
        }

        .item-summary-box p {
            font-size: 12px;
            color: #6b7280;
        }

        .info-row {
            margin-bottom: 18px;
        }

        .info-label {
            font-size: 12px;
            font-weight: 700;
            color: #6b7280;
            text-transform: uppercase;
            margin-bottom: 6px;
        }

        .info-box {
            background: #ffffff;
            border: 1px solid #e5e7eb;
            border-radius: 10px;
            padding: 12px 16px;
            font-size: 13px;
            color: #374151;
        }

        .payout-card {
            background: #e8f5e9;
            padding: 20px;
            border-radius: 12px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            border: 1px solid #c8e6c9;
        }

        .payout-lbl {
            font-size: 12px;
            color: #1b6938;
            font-weight: 600;
        }

        .payout-val {
            font-size: 26px;
            font-weight: 800;
            color: #1b6938;
        }

        .points-badge {
            color: #1b6938;
            font-weight: 700;
            font-size: 14px;
        }

        .notice-list {
            font-size: 12px;
            color: #6b7280;
            line-height: 1.6;
            margin-bottom: 24px;
            list-style-position: inside;
        }

        .btn-group {
            display: flex;
            gap: 12px;
        }

        .btn-edit {
            flex: 1;
            padding: 12px;
            background: #ffffff;
            color: #374151;
            border: 1px solid #d1d5db;
            border-radius: 8px;
            font-weight: 700;
            font-size: 14px;
            cursor: pointer;
            text-align: center;
            text-decoration: none;
        }

        .btn-schedule-final {
            flex: 1.5;
            padding: 12px;
            background: #1b6938;
            color: #ffffff;
            border: none;
            border-radius: 8px;
            font-weight: 700;
            font-size: 14px;
            cursor: pointer;
            transition: background 0.2s;
        }

        .btn-schedule-final:hover {
            background: #14532d;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="modal-card">
        <div class="modal-top">
            <div class="check-circle">
                <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"></polyline></svg>
            </div>
            <div>
                <h2>Confirm Pickup Booking</h2>
                <p>Please review your pickup request details before submitting.</p>
            </div>
        </div>

        <div class="item-summary-box">
            <div class="item-icon">
                <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="2" y="3" width="20" height="14" rx="2" ry="2"></rect><line x1="8" y1="21" x2="16" y2="21"></line><line x1="12" y1="17" x2="12" y2="21"></line></svg>
            </div>
            <div>
                <h4><asp:Label ID="lblConfirmItem" runat="server" Text="E-Waste Item"></asp:Label></h4>
                <p><asp:Label ID="lblConfirmDetails" runat="server" Text=""></asp:Label></p>
            </div>
        </div>

        <div class="info-row">
            <div class="info-label">Doorstep Pickup Address</div>
            <div class="info-box">
                <strong><asp:Label ID="lblConfirmUser" runat="server" Text=""></asp:Label></strong><br />
                <asp:Label ID="lblConfirmAddress" runat="server" Text=""></asp:Label>
            </div>
        </div>

        <div class="info-row">
            <div class="info-label">Scheduled Date & Time Slot</div>
            <div class="info-box">
                <asp:Label ID="lblConfirmSchedule" runat="server" Text=""></asp:Label>
            </div>
        </div>

        <div class="payout-card">
            <div>
                <div class="payout-lbl">Estimated User Payout Upon Pickup:</div>
                <div class="payout-val"><asp:Label ID="lblConfirmPrice" runat="server" Text="₹ 0.00"></asp:Label></div>
            </div>
            <div class="points-badge">+50 Reward Points ⭐</div>
        </div>

        <ul class="notice-list">
            <li>Our logistics partner will contact you 30 minutes prior to arrival.</li>
            <li>Cash payment or point credit is processed instantly after physical inspection.</li>
        </ul>

        <div class="btn-group">
            <a href="AddEWaste.aspx" class="btn-edit">EDIT DETAILS</a>
            <asp:Button ID="btnFinalSubmit" runat="server" Text="CONFIRM & SCHEDULE PICKUP" CssClass="btn-schedule-final" OnClick="btnFinalSubmit_Click" />
        </div>
    </div>
</asp:Content>
