<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="CustomerCreate.aspx.cs"
    Inherits="MyWebForm.CustomerCreate"
    MasterPageFile="~/Site.Master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
    body {
        background: #f2f2f2;
    }

    .customer-card {
        width: 650px;
        margin: 45px auto;
        background: #fff;
        border-radius: 15px;
        box-shadow: 0 4px 18px rgba(0,0,0,0.18);
        overflow: hidden;
    }

    .customer-header {
        background: linear-gradient(90deg, #1e88e5, #42a5f5);
        color: white;
        padding: 14px;
        text-align: center;
        font-size: 23px;
        font-weight: 600;
    }

    .customer-body {
        padding: 25px 30px;
    }

    label {
        font-size: 14px;
        font-weight: 600;
        margin-top: 12px;
        margin-bottom: 6px;
        display: block;
    }

    .form-control {
        width: 100%;
        height: 38px;
        font-size: 14px;
        border-radius: 6px;
    }

    textarea.form-control {
        height: 90px;
    }

    .button-group {
        margin-top: 22px;
    }

    .btn-save {
        width: 100%;
        background: #198754;
        color: white;
        border: none;
        padding: 10px;
        border-radius: 6px;
        margin-bottom: 8px;
    }

    .btn-cancel {
        width: 100%;
        background: #dc3545;
        color: white;
        border: none;
        padding: 10px;
        border-radius: 6px;
    }
</style>

<div class="customer-card">

    <div class="customer-header">
        👤 Create New Customer
    </div>

    <div class="customer-body">

        <label>Customer Number</label>
        <asp:TextBox ID="txtCustNo" runat="server"
            CssClass="form-control"
            placeholder="Enter Customer Number">
        </asp:TextBox>

        <label>First Name</label>
        <asp:TextBox ID="txtFirstName" runat="server"
            CssClass="form-control"
            placeholder="Enter First Name">
        </asp:TextBox>

        <label>Last Name</label>
        <asp:TextBox ID="txtLastName" runat="server"
            CssClass="form-control"
            placeholder="Enter Last Name">
        </asp:TextBox>

        <label>Mobile</label>
        <asp:TextBox ID="txtMobNo" runat="server"
            CssClass="form-control"
            placeholder="Enter Mobile Number">
        </asp:TextBox>

        <label>Email</label>
        <asp:TextBox ID="txtEmail" runat="server"
            CssClass="form-control"
            placeholder="Enter Email">
        </asp:TextBox>

        <label>GST</label>
        <asp:TextBox ID="txtGST" runat="server"
            CssClass="form-control"
            placeholder="Enter GST">
        </asp:TextBox>

        <label>Status</label>
        <asp:DropDownList ID="ddlStatus" runat="server"
            CssClass="form-control">
            <asp:ListItem Text="Active" Value="1"></asp:ListItem>
            <asp:ListItem Text="Inactive" Value="0"></asp:ListItem>
        </asp:DropDownList>

        <label>Type</label>
        <asp:DropDownList ID="ddlType" runat="server"
            CssClass="form-control">
            <asp:ListItem Text="Regular" Value="Regular"></asp:ListItem>
            <asp:ListItem Text="Walk-in" Value="Walk-in"></asp:ListItem>
        </asp:DropDownList>

        <asp:Label ID="lblMsg" runat="server" Visible="false"></asp:Label>

        <label>Address</label>
        <asp:TextBox ID="txtAddress" runat="server"
            CssClass="form-control"
            placeholder="Enter Address">
        </asp:TextBox>

        <label>City</label>
        <asp:TextBox ID="txtCity" runat="server"
            CssClass="form-control"
            placeholder="Enter City">
        </asp:TextBox>

        <label>State</label>
        <asp:TextBox ID="txtState" runat="server"
            CssClass="form-control"
            placeholder="Enter State">
        </asp:TextBox>

        <label>PIN Code</label>
        <asp:TextBox ID="txtPin" runat="server"
            CssClass="form-control"
            placeholder="Enter PIN Code">
        </asp:TextBox>

        <label>Country</label>
        <asp:TextBox ID="txtCountry" runat="server"
            CssClass="form-control"
            placeholder="Enter Country">
        </asp:TextBox>

        <label>Remarks</label>
        <asp:TextBox ID="txtRemarks" runat="server"
            CssClass="form-control"
            TextMode="MultiLine"
            Rows="4"
            placeholder="Enter Remarks">
        </asp:TextBox>

        <div class="button-group">

            <asp:Button ID="btnSave" runat="server"
                Text="💾 Save"
                CssClass="btn-save" />

            <asp:Button ID="btnCancel" runat="server"
                Text="Cancel"
                CssClass="btn-cancel" />

        </div>

    </div>

</div>

</asp:Content>