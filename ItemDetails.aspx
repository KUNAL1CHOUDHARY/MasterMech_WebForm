<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="ItemDetails.aspx.cs"
    Inherits="MyWebForm.ItemDetails"
    MasterPageFile="~/Site.Master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<h2 class="mb-4 text-primary">📦 Item Details</h2>

<div class="card shadow p-4" style="border-radius:15px;">

    <div class="row mb-3">
        <div class="col-md-3"><b>Item ID:</b></div>
        <div class="col-md-9"><asp:Label ID="lblId" runat="server" /></div>
    </div>

    <div class="row mb-3">
        <div class="col-md-3"><b>Description:</b></div>
        <div class="col-md-9"><asp:Label ID="lblDesc" runat="server" /></div>
    </div>

    <div class="row mb-3">
        <div class="col-md-3"><b>Type:</b></div>
        <div class="col-md-9"><asp:Label ID="lblType" runat="server" /></div>
    </div>

    <div class="row mb-3">
        <div class="col-md-3"><b>Price:</b></div>
        <div class="col-md-9"><asp:Label ID="lblPrice" runat="server" /></div>
    </div>

    <div class="row mb-3">
        <div class="col-md-3"><b>Quantity:</b></div>
        <div class="col-md-9"><asp:Label ID="lblQty" runat="server" /></div>
    </div>

    <div class="row mb-3">
        <div class="col-md-3"><b>GST:</b></div>
        <div class="col-md-9">
            CGST: <asp:Label ID="lblCGST" runat="server" /> |
            SGST: <asp:Label ID="lblSGST" runat="server" /> |
            IGST: <asp:Label ID="lblIGST" runat="server" />
        </div>
    </div>

    <div class="row mb-3">
        <div class="col-md-3"><b>Remarks:</b></div>
        <div class="col-md-9"><asp:Label ID="lblRemarks" runat="server" /></div>
    </div>

    <asp:Button runat="server"
        Text="⬅ Back"
        CssClass="btn btn-primary w-100 mt-3"
        PostBackUrl="~/ItemList.aspx" />

</div>

</asp:Content>