<%@ Page Title="EcoWaste - Onboard Recycler Partner" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeFile="AdminAddRecycler.aspx.cs" Inherits="E_Waste.AdminAddRecycler" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* ADD RECYCLER MODAL STYLES */
        .modal-card {
            max-width: 520px;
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

        .rec-icon-circle {
            width: 44px;
            height: 44px;
            background: #eef7f0;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
            color: #1b6938;
        }

        .rec-icon-circle svg {
            stroke: #1b6938;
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

        .form-group {
            margin-bottom: 18px;
        }

        .form-label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            color: #374151;
            margin-bottom: 6px;
        }

        .form-control {
            width: 100%;
            padding: 11px 14px;
            border: 1px solid #d1d5db;
            border-radius: 8px;
            font-size: 14px;
            outline: none;
            transition: border-color 0.2s;
        }

        .form-control:focus {
            border-color: #1b6938;
        }

        .btn-group {
            display: flex;
            gap: 12px;
            margin-top: 10px;
        }

        .btn-cancel {
            flex: 1;
            padding: 12px;
            background: #f3f4f6;
            color: #374151;
            border: none;
            border-radius: 8px;
            font-weight: 700;
            font-size: 14px;
            cursor: pointer;
            text-align: center;
            text-decoration: none;
            transition: background 0.2s;
        }

        .btn-cancel:hover {
            background: #e5e7eb;
        }

        .btn-save-rec {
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

        .btn-save-rec:hover {
            background: #14532d;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="modal-card">
        <div class="modal-top">
            <div class="rec-icon-circle"><svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="1" y="3" width="15" height="13"></rect><polygon points="16 8 20 8 23 11 23 16 16 16 16 8"></polygon><circle cx="5.5" cy="18.5" r="2.5"></circle><circle cx="18.5" cy="18.5" r="2.5"></circle></svg></div>
            <div>
                <h2>Onboard Recycler Partner</h2>
                <p>Register an authorized recycling agency & set service coverage zones.</p>
            </div>
        </div>

        <!-- Agency Name -->
        <div class="form-group">
            <label class="form-label">Agency / Organization Name</label>
            <asp:TextBox ID="txtAgencyName" runat="server" CssClass="form-control" placeholder="e.g. Gujarat CleanTech Recyclers Pvt Ltd"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvAgencyName" runat="server" ControlToValidate="txtAgencyName" 
                ErrorMessage="Agency Name is required." CssClass="val-error" Display="Dynamic" ValidationGroup="vgAddRecycler"></asp:RequiredFieldValidator>
        </div>

        <!-- GPCB License -->
        <div class="form-group">
            <label class="form-label">GPCB Pollution Control Board License No.</label>
            <asp:TextBox ID="txtLicenseNo" runat="server" CssClass="form-control" placeholder="e.g. GPCB/EW/2026-8812"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvLicenseNo" runat="server" ControlToValidate="txtLicenseNo" 
                ErrorMessage="License No. is required." CssClass="val-error" Display="Dynamic" ValidationGroup="vgAddRecycler"></asp:RequiredFieldValidator>
        </div>

        <!-- Coverage Zone -->
        <div class="form-group">
            <label class="form-label">Service Coverage Zone</label>
            <asp:DropDownList ID="ddlCoverageZone" runat="server" CssClass="form-control">
                <asp:ListItem>Amreli & Bhavnagar Region</asp:ListItem>
                <asp:ListItem>Rajkot & Jamnagar Region</asp:ListItem>
                <asp:ListItem>Ahmedabad & Vadodara Region</asp:ListItem>
                <asp:ListItem>Surat & South Gujarat Region</asp:ListItem>
            </asp:DropDownList>
        </div>

        <!-- Contact Email -->
        <div class="form-group">
            <label class="form-label">Contact Person Email</label>
            <asp:TextBox ID="txtContactEmail" runat="server" CssClass="form-control" placeholder="e.g. contact@cleantech.org"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvContactEmail" runat="server" ControlToValidate="txtContactEmail" 
                ErrorMessage="Contact Email is required." CssClass="val-error" Display="Dynamic" ValidationGroup="vgAddRecycler"></asp:RequiredFieldValidator>
        </div>

        <!-- Verification Status -->
        <div class="form-group">
            <label class="form-label">Verification Status</label>
            <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control">
                <asp:ListItem>Verified & Active (Ready for Job Assignment)</asp:ListItem>
                <asp:ListItem>Pending Document Audit (In Review)</asp:ListItem>
            </asp:DropDownList>
        </div>

        <!-- Buttons -->
        <div class="btn-group">
            <a href="AdminRecyclerPartners.aspx" class="btn-cancel">CANCEL</a>
            <asp:Button ID="btnSaveRecycler" runat="server" Text="+ REGISTER RECYCLER PARTNER" CssClass="btn-save-rec" 
                ValidationGroup="vgAddRecycler" OnClick="btnSaveRecycler_Click" />
        </div>
    </div>
</asp:Content>
