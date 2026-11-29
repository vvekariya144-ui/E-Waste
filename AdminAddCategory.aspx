<%@ Page Title="EcoWaste - Add E-Waste Category" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeFile="AdminAddCategory.aspx.cs" Inherits="E_Waste.AdminAddCategory" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* ADD CATEGORY MODAL STYLES */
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

        .cat-icon-circle {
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

        .cat-icon-circle svg {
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

        .btn-save-cat {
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

        .btn-save-cat:hover {
            background: #14532d;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="modal-card">
        <div class="modal-top">
            <div class="cat-icon-circle"><svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"></path></svg></div>
            <div>
                <h2>Add E-Waste Category</h2>
                <p>Define a new category, user payout rates, and bonus reward points.</p>
            </div>
        </div>

        <!-- Category Name -->
        <div class="form-group">
            <label class="form-label">Category Name</label>
            <asp:TextBox ID="txtCatName" runat="server" CssClass="form-control" placeholder="e.g. Home Appliances & Televisions"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvCatName" runat="server" ControlToValidate="txtCatName" 
                ErrorMessage="Category Name is required." CssClass="val-error" Display="Dynamic" ValidationGroup="vgAddCat"></asp:RequiredFieldValidator>
        </div>

        <!-- Category Icon -->
        <div class="form-group">
            <label class="form-label">Category Icon Name</label>
            <asp:TextBox ID="txtCatIcon" runat="server" CssClass="form-control" placeholder="e.g. Television / Smart Display"></asp:TextBox>
        </div>

        <!-- Pricing Unit Type -->
        <div class="form-group">
            <label class="form-label">Pricing Unit Type</label>
            <asp:DropDownList ID="ddlUnitType" runat="server" CssClass="form-control">
                <asp:ListItem>Per Piece (Fixed Payout)</asp:ListItem>
                <asp:ListItem>Per Kg (Weight Payout)</asp:ListItem>
            </asp:DropDownList>
        </div>

        <!-- Base Payout Rate -->
        <div class="form-group">
            <label class="form-label">Base Payout Rate (₹)</label>
            <asp:TextBox ID="txtBaseRate" runat="server" CssClass="form-control" placeholder="e.g. 150.00"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvBaseRate" runat="server" ControlToValidate="txtBaseRate" 
                ErrorMessage="Base Rate is required." CssClass="val-error" Display="Dynamic" ValidationGroup="vgAddCat"></asp:RequiredFieldValidator>
        </div>

        <!-- Bonus Reward Points -->
        <div class="form-group">
            <label class="form-label">Bonus Reward Points</label>
            <asp:TextBox ID="txtBonusPoints" runat="server" CssClass="form-control" placeholder="e.g. 25 PTS"></asp:TextBox>
        </div>

        <!-- Buttons -->
        <div class="btn-group">
            <a href="AdminCategoryRates.aspx" class="btn-cancel">CANCEL</a>
            <asp:Button ID="btnSaveCat" runat="server" Text="+ SAVE NEW CATEGORY" CssClass="btn-save-cat" 
                ValidationGroup="vgAddCat" OnClick="btnSaveCat_Click" />
        </div>
    </div>
</asp:Content>
